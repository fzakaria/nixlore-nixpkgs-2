From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: 0.1.1 -> 1.0.0
Date: Mon, 28 Aug 2023 20:12:16 +0000
Message-ID: <251864.rc1307904818@nixpkgs.nixlore.dev>
In-Reply-To: <251864.patch.ce4510f7c57e@nixpkgs.nixlore.dev>
References: <251864@nixpkgs.nixlore.dev> <251864.patch.ce4510f7c57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251864#discussion_r1307904818
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rofi-systemd/default.nix b/pkgs/tools/system/rofi-systemd/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "IvanMalison";
>      repo = "rofi-systemd";
>      rev = "v${version}";
> -    sha256 = "0lgffb6rk1kf91j4j303lzpx8w2g9zy2gk99p8g8pk62a30c5asm";
> +    sha256 = "sha256-ikwIc8vR2VV3bHXEtLrGgKklpz1NSRUJoJny0iRNViQ=";

I've seen that most packages that are using URI are using 'hash' instead of 'sha256'. Example:
    hash = "sha256-ikwIc8vR2VV3bHXEtLrGgKklpz1NSRUJoJny0iRNViQ=";
Docs: https://nixos.org/manual/nixpkgs/stable/#fetchurl
