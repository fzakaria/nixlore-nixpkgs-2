From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dinghy: init at 0.13.2
Date: Fri, 19 Aug 2022 12:08:59 +0000
Message-ID: <186763.rc950123089@nixpkgs.nixlore.dev>
In-Reply-To: <186763.patch.cc36db72d439@nixpkgs.nixlore.dev>
References: <186763@nixpkgs.nixlore.dev> <186763.patch.cc36db72d439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186763#discussion_r950123089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dinghy/default.nix b/pkgs/development/python-modules/dinghy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, aiohttp
> +, click-log
> +, emoji
> +, glom
> +, jinja2
> +, pyyaml
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
