From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Fri, 01 Jan 2021 20:17:37 +0000
Message-ID: <108137.c753376760@nixpkgs.nixlore.dev>
In-Reply-To: <108137@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#issuecomment-753376760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know why `nixpkgs-review` thinks `arp`, `mirage-nat`, `mirage-vnetif` and `tcpip` are broken.
> 
> Result of `nixpkgs-review pr 108137` [1](https://github.com/Mic92/nixpkgs-review)
> 
> 4 packages marked as broken and skipped:
> * ocamlPackages.arp
> * ocamlPackages.mirage-nat
> * ocamlPackages.mirage-vnetif
> * ocamlPackages.tcpip
> 
> 69 packages built:

In https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/mirage-vnetif/default.nix#L38 maintainers is wrote wrong.

```
error: Package ‘ocaml4.10.0-mirage-vnetif-0.5.0’ in /home/hotpi/src/nixpkgs/pkgs/development/ocaml-modules/mirage-vnetif/default.nix:35 has an invalid meta attrset:
        - key 'mantainers' is unrecognized; expected one of:
       ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'updateWalker', 'version'], refusing to evaluate.


(use '--show-trace' to show detailed location information`)
```
