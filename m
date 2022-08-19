From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 Aug 2022 13:30:57 +0000
Message-ID: <176557.rc950193301@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc950055404@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc950055404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r950193301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -38,6 +38,12 @@ directory.
> [...]
> +definitions from the [`interactive` submodule](#opt-interactive). This gives you
> +a more usable, graphical, but slightly different configuration.
> +
> +To run only the regular configuration, build the `<test>.driver` attribute
> +instead, and call it with the flag `result/bin/nixos-test-driver --interactive`.
> +
> +You can add your own interactive-only test configuration by adding extra
> +configuration to the [`interactive` submodule](#opt-interactive).

You'd follow the instructions and then you get a python repl where you can do anything the `testScript` can do, as described in `#sec-running-nixos-tests-interactively`.

> how driverInteractive plays into this

It seems that this paragraph answers your question:

> The `.driverInteractive` attribute combines the regular test configuration with
> definitions from the [`interactive` submodule](#opt-interactive). This gives you
> a more usable, graphical, but slightly different configuration.

Could you perhaps refine your question?
