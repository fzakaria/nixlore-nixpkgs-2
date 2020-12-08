From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BAP fails to evaluate
Date: Tue, 08 Dec 2020 17:16:09 +0000
Message-ID: <106365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106365
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`ocamlPackages.bap` fails to evaluate.

**To Reproduce**

```
nix-shell -p ocamlPackages.bap
warning: unknown setting 'extra-sandbox-paths'
error: --- ThrownError ----------------------------------------------------------------------------------------------------------------------------- nix-shell
BAP needs core_kernel-0.12 (hence OCaml 4.07)
(use '--show-trace' to show detailed location information)
```

**Notify maintainers**

Poke @maurer, @vbgl.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre251971.a371c107116 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(pamplemousse): `"nixos-hardware"`
 - channels(root): `"nixos-21.03pre251971.a371c107116, nixos-hardware"`
 - nixpkgs: `/home/pamplemousse/Workspace/tools/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106365
