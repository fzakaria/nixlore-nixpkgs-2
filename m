From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Fri, 19 Mar 2021 21:34:57 +0000
Message-ID: <112318.rc597986596@nixpkgs.nixlore.dev>
In-Reply-To: <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r597986596
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -1,34 +1,80 @@
> [...]
> +, ujson
> +, zope_interface
>  }:
> +
>  buildPythonPackage rec {
>    pname = "autobahn";
> -  version = "20.12.3";
> +  version = "21.2.1";

latest is 21.3.1, maybe update the PR and feel free to cherry-pick https://github.com/NixOS/nixpkgs/pull/116971/commits/e99732a96cf6715277db7d1db89763b37150611c into this PR
