From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.6.1 -> 1.7.0
Date: Sun, 24 Oct 2021 14:27:00 +0000
Message-ID: <142716.rc735126665@nixpkgs.nixlore.dev>
In-Reply-To: <142716.patch.99cfa6cff8ef@nixpkgs.nixlore.dev>
References: <142716@nixpkgs.nixlore.dev> <142716.patch.99cfa6cff8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142716#discussion_r735126665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -7,13 +7,13 @@
> [...]
>      owner = "dunst-project";
>      repo = "dunst";
>      rev = "v${version}";
> -    sha256 = "0lga1kj2vjbj9g9rl93nivngjmk5fkxdxwal8w96x9whwk9jvdga";
> +    sha256 = "sha256-BWbvGetXXCXbfPRY+u6gEfzBmX8PLSnI6a5vfCByiC0=";
>    };
>  
>    nativeBuildInputs = [ perl pkg-config which systemd makeWrapper ];

please remove gtk3
