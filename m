From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 10:00:05 +0000
Message-ID: <218587.rc1136803522@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.640cfc04ee96@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.640cfc04ee96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1136803522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telepath/default.nix b/pkgs/development/python-modules/telepath/default.nix
> @@ -0,0 +1,32 @@
> +{ buildPythonPackage
> +, django
> +, fetchFromGitHub
> +, lib
> +, python3

```suggestion
, python
```
