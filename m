From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Sun, 11 Apr 2021 15:03:20 +0000
Message-ID: <119135.rc611201705@nixpkgs.nixlore.dev>
In-Reply-To: <119135.patch.b2db99771a3b@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev> <119135.patch.b2db99771a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#discussion_r611201705
X-GitHub-Login: SuperSandro2000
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

```suggestion
  version = "unstable-2021-04-10";
```
