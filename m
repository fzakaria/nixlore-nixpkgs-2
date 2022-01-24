From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin_hash: init at 1.0.1
Date: Mon, 24 Jan 2022 15:20:48 +0000
Message-ID: <156497.rc790848342@nixpkgs.nixlore.dev>
In-Reply-To: <156497.patch.60638a2dc5f7@nixpkgs.nixlore.dev>
References: <156497@nixpkgs.nixlore.dev> <156497.patch.60638a2dc5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156497#discussion_r790848342
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groestlcoin_hash/default.nix b/pkgs/development/python-modules/groestlcoin_hash/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, stdenv

This doesn't seem to be used:
```suggestion
```
