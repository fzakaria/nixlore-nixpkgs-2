From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.coconut: 2.1.1 -> 2.2.0
Date: Thu, 17 Nov 2022 16:12:12 +0000
Message-ID: <201643.rc1025400930@nixpkgs.nixlore.dev>
In-Reply-To: <201643.patch.dce177b067b0@nixpkgs.nixlore.dev>
References: <201643@nixpkgs.nixlore.dev> <201643.patch.dce177b067b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201643#discussion_r1025400930
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "evhub";
>      repo = "coconut";
> -    rev = "v${version}";
> -    sha256 = "sha256-TkMwOE/Jug1zKjR1048o/Jmn8o9/oQPNqzwXYakwpgs=";
> +    rev = "refs/tags/v${version}";

@ryantm seems like the bot is adding a bit extra on the rev attribute
