From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vouch-proxy: init at 0.23.1
Date: Mon, 05 Apr 2021 17:51:45 +0000
Message-ID: <118615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initializes a package for vouch-proxy.  Its developers describe it as
"an SSO and OAuth / OIDC login solution for Nginx using the auth_request
module".

Upstream project is here: https://github.com/vouch/vouch-proxy.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/90728

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118615
base-commit: 91b77fe6942fe999b1efbe906dc98024d1917c0d
