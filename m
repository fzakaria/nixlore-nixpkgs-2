From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sat, 02 Jan 2021 11:14:56 +0000
Message-ID: <108186.rc550871276@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc550836015@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc550836015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r550871276
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/nix-support.patch b/pkgs/development/python-modules/catboost/nix-support.patch
> @@ -0,0 +1,124 @@
> [...]
> +@@ -12,8 +12,8 @@ endef
> + _CC_VERSION = $(shell echo '$(_CC_TEST)' | $(CC) -E -P -)
> + $(info _CC_VERSION = '$(_CC_VERSION)')
> + 
> +-ifneq '$(_CC_VERSION)' '7 0'
> +-    $(error clang 7.0 is required)
> ++ifneq '$(_CC_VERSION)' '7 1'
> ++    $(error clang 7.1 is required)

We have clang 7.1.0 in 20.03 and 20.09. I think upstream states 7.0, because it's in Ubuntu 20.04.
