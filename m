From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Wed, 08 Nov 2023 01:02:37 +0000
Message-ID: <189714.rc1385822096@nixpkgs.nixlore.dev>
In-Reply-To: <189714.patch.2527a27eb214@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev> <189714.patch.2527a27eb214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#discussion_r1385822096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -387,6 +389,19 @@ While inside an interactive `nix-shell`, if you wanted to run all phases in the
> [...]
> +
> +##### `addPhase`
> +
> +The `addPhase` function allows one to define the order between two phases. It takes two arguments, each the name of a phase, where the first corresponds to the phase that needs to be run before the second.
> +
> +##### `addPhases`
> +
> +The `addPhase` function allows one to define the order between multiple phases. It takes an array of phase names as argument. Phases are to be executed in the given order with the first phase executed before all others.

```suggestion
The `addPhases` function allows one to define the order between multiple phases. It takes an array of phase names as argument. Phases are to be executed in the given order with the first phase executed before all others.
```
