From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: init as 4.0.1
Date: Thu, 23 Dec 2021 19:38:40 +0000
Message-ID: <151131.rc774751012@nixpkgs.nixlore.dev>
In-Reply-To: <151131.rc771774789@nixpkgs.nixlore.dev>
References: <151131@nixpkgs.nixlore.dev> <151131.rc771774789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151131#discussion_r774751012
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-uSKzHo1lEBiXsi1rOKvfD2zVlkAUVZ5k0y8iiTXYE2A=";
> +  };
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  doCheck = false;

If you feel like it, it's very common for derivations to setup git a bit in preCheck, see [here](https://sourcegraph.com/search?q=context:global+git+config+repo:nixos/nixpkgs&patternType=literal) for examples.
