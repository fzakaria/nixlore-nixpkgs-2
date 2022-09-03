From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:55:17 +0000
Message-ID: <189539.rc962186176@nixpkgs.nixlore.dev>
In-Reply-To: <189539.r1095544960@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.r1095544960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962186176
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/copy-package.py b/pkgs/build-support/node/build-npm-package/hooks/copy-package.py
> @@ -0,0 +1,39 @@
> +import json

Should IMO be done in bash instead, just like the other python scripts.
