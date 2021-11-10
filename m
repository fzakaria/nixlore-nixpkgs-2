From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-resampler: patchPhase -> postPatch
Date: Wed, 10 Nov 2021 16:43:49 +0000
Message-ID: <145379.rc746782043@nixpkgs.nixlore.dev>
In-Reply-To: <145379.patch.47d794a7e26e@nixpkgs.nixlore.dev>
References: <145379@nixpkgs.nixlore.dev> <145379.patch.47d794a7e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145379#discussion_r746782043
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/zita-resampler/default.nix b/pkgs/development/libraries/audio/zita-resampler/default.nix
> @@ -13,7 +14,7 @@ stdenv.mkDerivation rec {
>      "SUFFIX="
>    ];
>  
> -  patchPhase = ''
> +  postPatch = ''
>      cd source
>      sed -e "s@ldconfig@@" -i Makefile
>    '';

Can you please rebase with `master`? This is not its current contents: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/audio/zita-resampler/default.nix#L16-L23
