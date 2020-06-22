From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.tempora,cheroot: fix
Date: Mon, 22 Jun 2020 22:51:11 +0000
Message-ID: <91322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91322
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes builds
closes: #91220

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
39 packages updated:
bareos ceph ceph ceph-client errbot fava (1.14 → 1.15) FlexGet mnemosyne python27Packages.flask-restful (0.3.6 → 0.3.8) python2.7-flask-restplus python2.7-ihatemoney python3.7-cheroot python3.7-cherrypy python37Packages.flask-restful (0.3.6 → 0.3.8) python3.7-flask-restplus python3.7-ihatemoney python3.7-irc python3.7-jaraco.itertools python3.7-jaraco.logging python3.7-portend python3.7-pyalgotrade python3.7-tempora python3.7-ws4py python3.7-zerobin python3.8-cheroot python3.8-cherrypy python38Packages.flask-restful (0.3.6 → 0.3.8) python3.8-flask-restplus python3.8-ihatemoney python3.8-irc python3.8-jaraco.itertools python3.8-jaraco.logging python3.8-portend python3.8-pyalgotrade python3.8-tempora python3.8-ws4py python3.8-zerobin samba tribler

5 packages removed:
python2.7-inflect (†4.1.0) python2.7-jaraco.itertools (†5.0.0) python2.7-jaraco.logging (†3.0.0) python2.7-jinja2_pluralize (†0.3.0) python2.7-tempora (†3.0.0)
```
```
https://github.com/NixOS/nixpkgs/pull/91322
4 packages failed to build:
bareos python27Packages.ihatemoney python37Packages.ihatemoney python38Packages.ihatemoney

35 packages built:
ceph ceph-client errbot fava flexget libceph mnemosyne python27Packages.flask-restful python27Packages.flask-restplus python37Packages.cheroot python37Packages.cherrypy python37Packages.flask-restful python37Packages.flask-restplus python37Packages.irc python37Packages.jaraco_itertools python37Packages.jaraco_logging python37Packages.portend python37Packages.pyalgotrade python37Packages.tempora python37Packages.ws4py python37Packages.zerobin python38Packages.cheroot python38Packages.cherrypy python38Packages.flask-restful python38Packages.flask-restplus python38Packages.irc python38Packages.jaraco_itertools python38Packages.jaraco_logging python38Packages.portend python38Packages.pyalgotrade python38Packages.tempora python38Packages.ws4py python38Packages.zerobin samba4Full tribler
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91322
base-commit: fd1c513acaecb97e299e331969881e59706709a1
