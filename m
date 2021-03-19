From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Fri, 19 Mar 2021 21:28:58 +0000
Message-ID: <112318.rc597984373@nixpkgs.nixlore.dev>
In-Reply-To: <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r597984373
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -1,34 +1,80 @@
> [...]
> +, msgpack
> +, passlib
> +, pynacl
> +, pytest-asyncio
> +, pytestCheckHook
> +, pythonOlder
> +, six
> +, trollius

six and trollius are no longer required
