From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shotcut: 21.09.20 -> 23.07.29
Date: Sun, 20 Aug 2023 20:15:09 +0000
Message-ID: <250186.rc1299429618@nixpkgs.nixlore.dev>
In-Reply-To: <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
References: <250186@nixpkgs.nixlore.dev> <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250186#discussion_r1299429618
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -10,29 +9,29 @@
> [...]
> +  version = "23.07.29";
>  
>    src = fetchFromGitHub {
>      owner = "mltframework";
>      repo = "shotcut";
>      rev = "v${version}";
> -    sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
> +    sha256 = "hd8xUGvP/8eMO7KQfqLqIkIeG6Z5xENlMOOtNLRcvvU=";

use SRI hash (`hash = "...";`)
