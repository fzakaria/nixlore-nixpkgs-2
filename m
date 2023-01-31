From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eval failure androidenv.androidPkgs_9_0.google-tv-addons
Date: Tue, 31 Jan 2023 18:54:17 +0000
Message-ID: <213826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213826
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
$ nix eval .#androidenv.androidPkgs_9_0.google-tv-addons
error: attribute '28' missing

       at /nix/store/48bqcyzzr13h8b8dbyj36hrhqhii4z7r-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:235:17:

          234|       inherit os;
          235|       package = addons.addons.${version}.google_tv_addon;
             |                 ^
          236|     }
       Did you mean one of 18, 21, 22, 23 or 24?
(use '--show-trace' to show detailed location information)
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@volth or @svanderburg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213826
