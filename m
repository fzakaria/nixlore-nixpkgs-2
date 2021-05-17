From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.topology: init
Date: Mon, 17 May 2021 06:23:57 +0000
Message-ID: <122365.c842033193@nixpkgs.nixlore.dev>
In-Reply-To: <122365@nixpkgs.nixlore.dev>
References: <122365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122365#issuecomment-842033193
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril @vbgl could you help me out here? I'm not sure what to do about the following error:
```ShellSession
$ nix build .#coqPackages_8_11.topology
error: builder for '/nix/store/dm6j2119fn5f4dppy1b6wqiwa3akcdz4-coq8.11-topology-8.12.0.drv' failed with exit code 2;
       last 10 log lines:
       > *** Warning: in file WeakTopology.v, library ZornsLemma.FiniteIntersections is required and has not been found in the loadpath!
       > COQC TopologicalSpaces.v
       > File "./TopologicalSpaces.v", line 2, characters 31-48:
       > Error: Cannot find a physical path bound to logical path matching suffix
       > <> and prefix ZornsLemma.
       >
       > make[2]: *** [Makefile.coq:678: TopologicalSpaces.vo] Error 1
       > make[1]: *** [Makefile.coq:327: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-coq8.11-topology-8.12.0.drv-0/source'
       > make: *** [Makefile:2: all] Error 2
       For full logs, run 'nix log /nix/store/dm6j2119fn5f4dppy1b6wqiwa3akcdz4-coq8.11-topology-8.12.0.drv
```
