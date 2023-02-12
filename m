From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: less / lesspipe: no strings command when decompressing brotli file.
Date: Sun, 12 Feb 2023 23:54:54 +0000
Message-ID: <216087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216087
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
$ less log.br
==> (lesspipe 2.07) append : to filename to view the original brotli file
/nix/store/ffq874rlpwjgj2ix6varyj483bbn05mb-lesspipe-2.07/bin/.lesspipe.sh-wrapped: line 195: strings: command not found
```
### Notify maintainers
@martijnvermaat 

```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10-bcachefs-5fc458d, NixOS, 23.05 (Stoat), 23.05pre452935.724bfc08923`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(daniel): `"home-manager"`
 - channels(root): `"nixos, nixos-unstable, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216087
