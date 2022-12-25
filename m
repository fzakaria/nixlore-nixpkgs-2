From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] classicube: add .desktop file
Date: Sun, 25 Dec 2022 08:59:20 +0000
Message-ID: <207282.rc1056921076@nixpkgs.nixlore.dev>
In-Reply-To: <207282.rc1056800305@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev> <207282.rc1056800305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282#discussion_r1056921076
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -75,6 +76,21 @@ stdenv.mkDerivation rec {
> [...]
> +    [Desktop Entry]
> +    Type = Application
> +    Exec = "$out/bin/ClassiCube"
> +    Icon = "$out/share/resources/CCicon.png"
> +    Name = ClassiCube
> +    GenericName = Sandbox Block Game
> +    Categories = ["Game"]
> +    EOF

Yeah, please do use that
