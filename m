From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buzztrax: init at unstable-2022-01-26
Date: Mon, 22 May 2023 09:14:12 +0000
Message-ID: <233364.rc1200229921@nixpkgs.nixlore.dev>
In-Reply-To: <233364.rc1200099415@nixpkgs.nixlore.dev>
References: <233364@nixpkgs.nixlore.dev> <233364.rc1200099415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233364#discussion_r1200229921
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/buzztrax/default.nix b/pkgs/applications/audio/buzztrax/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    orc
> +    fluidsynth
> +  ];
> +
> +  meta = with lib; {
> +    description = "Buzztrax is a modular music composer for Linux.";
> +    homepage = "https://www.buzztrax.org/";
> +    license = licenses.lgpl2;

`lgpl21` is deprecated in nixpkgs. The default substitute is `lgpl21Plus`, unless `lgpl21Only` is made explicit by upstream.
