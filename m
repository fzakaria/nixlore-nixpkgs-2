From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Sun, 11 Apr 2021 15:34:10 +0000
Message-ID: <119135.rc611205782@nixpkgs.nixlore.dev>
In-Reply-To: <119135.rc611201705@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev> <119135.rc611201705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#discussion_r611205782
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -1,16 +1,16 @@
> [...]
> -, git, makeWrapper, sassc, hyperkitty, postorius, whoosh
> +, git, makeWrapper, sassc, hyperkitty, postorius, whoosh, setuptools-scm
>  }:
>  
>  buildPythonPackage rec {
>    pname = "mailman-web-unstable";
> -  version = "2019-09-29";
> +  version = "2021-04-10";

Is this necessary? The package name has unstable. I feel if we're doing this we should remove "unstable" from the package name.
