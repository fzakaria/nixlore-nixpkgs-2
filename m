From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: refactor to build using app.asar
Date: Thu, 25 Feb 2021 15:41:44 +0000
Message-ID: <114322.rc582939554@nixpkgs.nixlore.dev>
In-Reply-To: <114322.rc582716126@nixpkgs.nixlore.dev>
References: <114322@nixpkgs.nixlore.dev> <114322.rc582716126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114322#discussion_r582939554
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -34,23 +34,23 @@ in stdenv.mkDerivation rec {
> [...]
> -    sha256 = "AkPx7X00kEds7B1syXJPSV1+TJlqQ7NnR6w9wSG2BRw=";
> +      "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
> +    sha256 = "1acy0dny04c8rdxqvsq70aa7vd8rgyjarcrf57mhh26ai5wiw81s";
>    };
>  
>    nativeBuildInputs = [ makeWrapper graphicsmagick ];
>  
>    unpackPhase = ''

to be honest, I don't know. I'll try removing and see if it works.
