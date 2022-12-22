From: "berryp" <berryp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Obsidian: 1.0.3 -> 1.1.8
Date: Thu, 22 Dec 2022 00:22:10 +0000
Message-ID: <207111.rc1054967450@nixpkgs.nixlore.dev>
In-Reply-To: <207111.rc1054808110@nixpkgs.nixlore.dev>
References: <207111@nixpkgs.nixlore.dev> <207111.rc1054808110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207111#discussion_r1054967450
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -12,20 +12,20 @@
> [...]
> +    maintainers = with maintainers; [ atila conradmearns zaninime opeik berryp ];
>    };
>  
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "sha256-DYF9fEpZaP4tD/eeZAegDahR7UZyroqNB9bn2U7sgXs=" else "sha256-MpQk5g4184ZkCAjLU5Ug0ReWgVADskS1QuMcnPdNofs=";
> +    sha256 = if stdenv.isDarwin then "047cqlyc7s3xf7f5va7gf6ay898lrx34jn06w36a76004qj33bvs" else "1p8l9hpcarlg7ky4p75nd2cbn9rdfs3v2fgd1bkh4gs0vnsryr0h";

Thanks for the link to docs!
