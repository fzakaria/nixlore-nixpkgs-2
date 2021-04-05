From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:54:33 +0000
Message-ID: <108366.rc607379939@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.77f100e06dfa@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.77f100e06dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qdjango/default.nix b/pkgs/desktops/lomiri/qdjango/default.nix
> @@ -0,0 +1,49 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, qmake, doxygen
> +, qtbase
> +}:
> +
> +mkDerivation rec {
> +  pname = "qdjango-unstable";
> +  version = "2018-03-07";

```suggestion
  pname = "qdjango";
  version = "unstable-2018-03-07";
```
