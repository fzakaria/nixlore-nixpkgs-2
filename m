From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: Add missing dependency
Date: Thu, 01 Apr 2021 08:49:54 +0000
Message-ID: <118211.rc605484148@nixpkgs.nixlore.dev>
In-Reply-To: <118211.patch.379fbd56dd97@nixpkgs.nixlore.dev>
References: <118211@nixpkgs.nixlore.dev> <118211.patch.379fbd56dd97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118211#discussion_r605484148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -27,6 +27,7 @@ buildPythonApplication rec {
>        simplejson
>        werkzeug
>        jaraco_functools
> +      setuptools_scm

```suggestion
      setuptools-scm
```
