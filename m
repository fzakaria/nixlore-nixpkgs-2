From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Mon, 29 Aug 2022 09:43:14 +0000
Message-ID: <185118.rc957102763@nixpkgs.nixlore.dev>
In-Reply-To: <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r957102763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, feedparser
> +, httpx
> +, loca
> +, markdownify
> +, trio }:
> +buildPythonPackage rec {

```suggestion
, trio
}:

buildPythonPackage rec {
```
