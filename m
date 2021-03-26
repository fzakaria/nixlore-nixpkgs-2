From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llfuse: disable tests on Darwin
Date: Fri, 26 Mar 2021 17:51:30 +0000
Message-ID: <117695.rc602486718@nixpkgs.nixlore.dev>
In-Reply-To: <117695.patch.f7c5b3180ad1@nixpkgs.nixlore.dev>
References: <117695@nixpkgs.nixlore.dev> <117695.patch.f7c5b3180ad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117695#discussion_r602486718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -26,21 +26,18 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [ cython pkg-config ];
> -

Don't delete random stuff.
