From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sanic: 21.3.4 -> 21.9.1, sanic-routing: 0.6.2 -> 0.7.2
Date: Thu, 11 Nov 2021 13:40:35 +0000
Message-ID: <144672.rc747507622@nixpkgs.nixlore.dev>
In-Reply-To: <144672.rc747506878@nixpkgs.nixlore.dev>
References: <144672@nixpkgs.nixlore.dev> <144672.rc747506878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144672#discussion_r747507622
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -23,28 +23,19 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0vldlic8gqcf56fqb31igycqf11syd9csk66v34w6dim54lcny2b";
> +    sha256 = "sha256-TRrJr/L8AXLAARPjhBi2FxNh+jvxxdeMN24cT1njmqY=";
>    };
>  
> -  patches = [
> -    # Allow later websockets release, https://github.com/sanic-org/sanic/pull/2154
> -    (fetchpatch {

Will do any cleanups in this PR: https://github.com/NixOS/nixpkgs/pull/145022
