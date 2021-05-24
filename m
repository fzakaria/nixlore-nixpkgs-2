From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:04:01 +0000
Message-ID: <124181.rc638077930@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637811551@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637811551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638077930
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  unpackPhase = ''
> +    sh $src --noexec --target source
> +  '';
> +
> +  sourceRoot = "source";
> +
> +  buildPhase = "";

Yep. Looks good and cleaner. Thanks for the hint.
