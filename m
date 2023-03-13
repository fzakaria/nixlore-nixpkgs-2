From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 13 Mar 2023 22:26:38 +0000
Message-ID: <217229.rc1134679627@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1134679627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ''
> +, fetchOutputHash
> +, meta ? { }
> +, nativeBuildInputs ? [ ]
> +, pname
> +, postUnpack ? ""
> +, src
> +, version

This is not very extensible. Please take a look from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix
