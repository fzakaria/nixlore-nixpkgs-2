From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.irctokens: 2.0.1 -> 2.0.2, python3Packages.ircstates: 0.11.8 -> 0.12.1, python3Packages.ircrobots: 0.4.6 -> 0.6.6
Date: Thu, 17 Aug 2023 16:19:00 +0000
Message-ID: <249740.rc1297453715@nixpkgs.nixlore.dev>
In-Reply-To: <249740.rc1297348444@nixpkgs.nixlore.dev>
References: <249740@nixpkgs.nixlore.dev> <249740.rc1297348444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249740#discussion_r1297453715
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ircrobots/default.nix b/pkgs/development/python-modules/ircrobots/default.nix
> @@ -13,21 +13,19 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "jesopo";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-+BrS1+ZkgwT/qvqD0PwRZi2LF+31biS738SzKH1dy7w=";
> +    sha256 = "111383anz834kc9mhmi0yvsvc95qfj0xw17v95vp1pqn973v6n56";

:+1:, is there an easy way for me to have Nix 2.3 output SRI hashes by default to avoid this happening in the future? I don't mind running a patched version.
