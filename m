From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsd: 0.23.1 -> 1.0.0, modernise packages, thin out maintainers
Date: Mon, 28 Aug 2023 11:51:32 +0000
Message-ID: <251831.rc1307324690@nixpkgs.nixlore.dev>
In-Reply-To: <251831.rc1306732110@nixpkgs.nixlore.dev>
References: <251831@nixpkgs.nixlore.dev> <251831.rc1306732110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251831#discussion_r1307324690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
> @@ -9,23 +9,26 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Peltoche";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-FY1odcKBl7zJ+MxfohkmC1e45fPQK3MKB3orQdCRpA4=";
> +    repo = "lsd";
> +    rev = "v${version}";
> +    hash = "sha256-FY1odcKBl7zJ+MxfohkmC1e45fPQK3MKB3orQdCRpA4=";

whopsie 😓
