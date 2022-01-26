From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ilua: init at 0.2.1
Date: Wed, 26 Jan 2022 21:32:32 +0000
Message-ID: <156866.rc793068715@nixpkgs.nixlore.dev>
In-Reply-To: <156866.patch.3ec06ba75ca2@nixpkgs.nixlore.dev>
References: <156866@nixpkgs.nixlore.dev> <156866.patch.3ec06ba75ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156866#discussion_r793068715
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txzmq/default.nix b/pkgs/development/python-modules/txzmq/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pyzmq
> +, twisted }:

```suggestion
, twisted
}:
```
