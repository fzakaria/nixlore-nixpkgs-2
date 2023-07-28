From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asitop: init at 0.0.23
Date: Fri, 28 Jul 2023 15:10:17 +0000
Message-ID: <233224.rc1277680798@nixpkgs.nixlore.dev>
In-Reply-To: <233224.patch.d56b8d990dbf@nixpkgs.nixlore.dev>
References: <233224@nixpkgs.nixlore.dev> <233224.patch.d56b8d990dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233224#discussion_r1277680798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dashing/default.nix b/pkgs/development/python-modules/dashing/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, python3

Not okay in `pythonPackages`. This would use Python 3.10 for `python311Packages.dashing`. Fixed in https://github.com/NixOS/nixpkgs/pull/244135
