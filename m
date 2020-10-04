From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{irctokens,ircstates,ircrobots}: init
Date: Sun, 04 Oct 2020 16:38:07 +0000
Message-ID: <99521.rc499264841@nixpkgs.nixlore.dev>
In-Reply-To: <99521.rc499264274@nixpkgs.nixlore.dev>
References: <99521@nixpkgs.nixlore.dev> <99521.rc499264274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99521#discussion_r499264841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncio-throttle/default.nix b/pkgs/development/python-modules/asyncio-throttle/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  checkInputs = [
> +    pytest-asyncio
> +    #pytest-trio
> +    #pytest-tornasync
> +    #pytest-twisted
> +    pytestCheckHook
> +    #twisted
> +  ];

Leftovers, had to choose one runtime to run the tests with. Removed!
