From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 09:45:54 +0000
Message-ID: <119132.rc611482380@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611467625@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611482380
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, ...}:

The only problem I see with doing it in the mixRelease, is that you need to compile your stuff twice, once for the tests and once for the final release.
