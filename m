From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 13:47:05 +0000
Message-ID: <128503.rc659801835@nixpkgs.nixlore.dev>
In-Reply-To: <128503@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r659801835
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -235,6 +235,7 @@ in
>    magnetico = handleTest ./magnetico.nix {};
>    mailcatcher = handleTest ./mailcatcher.nix {};
>    mailhog = handleTest ./mailhog.nix {};
> +  makeWrapper = handleTest ./makeWrapper.nix {};

This looks misplaced? This surely isn't a NixOS test.
