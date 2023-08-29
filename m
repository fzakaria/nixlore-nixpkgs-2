From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytimeparse2: init at 1.7.1 python3Packages.mysql-connector: 8.0.29 -> 8.0.33 sqlite3-to-mysql: 1.4.19 -> 2.0.3
Date: Tue, 29 Aug 2023 14:26:29 +0000
Message-ID: <252135.rc1308922864@nixpkgs.nixlore.dev>
In-Reply-To: <252135.rc1308889984@nixpkgs.nixlore.dev>
References: <252135@nixpkgs.nixlore.dev> <252135.rc1308889984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252135#discussion_r1308922864
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch b/pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
> @@ -1,36 +1,22 @@
> [...]
> - COMMON_USER_OPTIONS = [
> -     ("byte-code-only", None,
> -      "remove Python .py files; leave byte code .pyc only"),
> ---
> -2.31.1
> 
> + COMMON_USER_OPTIONS = [
> +     (

No, this is how upstream has its file formatted. See https://github.com/mysql/mysql-connector-python/blob/3fe87a163de1c1dfcf1de60bbabecc30394c3ef6/cpydist/__init__.py#L71-L75
