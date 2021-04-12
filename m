From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 09:33:13 +0000
Message-ID: <119132.rc611473664@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611467625@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611473664
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, ...}:

Sorry for being vague here.

When I meant tests from the repo, I was thinking about the test suite, that is run in elixir with `mix test`. I realize though that I don't think you can do it with a release. You can probably abuse the mixRelease, and override to not output a release but just run mixTest.

Let me know if anything doesn't make sense.
