From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 4.208.0 -> 5.264.1
Date: Fri, 28 Jul 2023 15:14:35 +0000
Message-ID: <224795.rc1277685918@nixpkgs.nixlore.dev>
In-Reply-To: <224795.patch.18cc1ed2dc3b@nixpkgs.nixlore.dev>
References: <224795@nixpkgs.nixlore.dev> <224795.patch.18cc1ed2dc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224795#discussion_r1277685918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glad2/default.nix b/pkgs/development/python-modules/glad2/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, python3

Not okay in `pythonPackages`. This would use Python 3.10 for `python311Packages.glad2`. Fixed in https://github.com/NixOS/nixpkgs/pull/244135
