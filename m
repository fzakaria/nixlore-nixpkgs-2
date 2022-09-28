From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Wed, 28 Sep 2022 02:24:35 +0000
Message-ID: <193248.rc981881204@nixpkgs.nixlore.dev>
In-Reply-To: <193248.rc981774468@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.rc981774468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981881204
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
> @@ -1,8 +1,9 @@
> [...]
>  
> -{ pname
> -, version
> -, attrPath ? pname
> +{ name ? ""
> +, pname ? ""
> +, version ? ""
> +, attrPath ? ""

Done.
