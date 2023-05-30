From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.dissect: 3.5 -> 3.6
Date: Tue, 30 May 2023 23:23:46 +0000
Message-ID: <234492.rc1210927952@nixpkgs.nixlore.dev>
In-Reply-To: <234492.rc1208219660@nixpkgs.nixlore.dev>
References: <234492@nixpkgs.nixlore.dev> <234492.rc1208219660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234492#discussion_r1210927952
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -1,8 +1,8 @@
> -{ buildPythonPackage
> +{ lib
> +, buildPythonPackage
>  , cython

I know it's a matter of style... it's just that my style is to keep things alphabetical :P this change is also not relevant to the real content of the PR, better to keep the git blame clean
