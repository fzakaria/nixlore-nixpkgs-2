From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.ibis-framework: 5.1.0 -> 6.0.0
Date: Fri, 11 Aug 2023 09:48:46 +0000
Message-ID: <246170.rc1291132932@nixpkgs.nixlore.dev>
In-Reply-To: <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev> <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170#discussion_r1291132932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -166,17 +145,12 @@ buildPythonPackage rec {
>    preCheck = ''
>      set -eo pipefail

```suggestion
```
I don't think this is necessary
