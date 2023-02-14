From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.coconut: 2.1.1 -> 2.2.0
Date: Tue, 14 Feb 2023 21:21:40 +0000
Message-ID: <201643.rc1106394193@nixpkgs.nixlore.dev>
In-Reply-To: <201643.rc1025400930@nixpkgs.nixlore.dev>
References: <201643@nixpkgs.nixlore.dev> <201643.rc1025400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201643#discussion_r1106394193
X-GitHub-Login: ryantm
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

Yep, this is part of the python update script to avoid ambiguities between tag and branch names.
