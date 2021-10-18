From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cmusfm: use versiont tags, add compile options
Date: Mon, 18 Oct 2021 20:45:20 +0000
Message-ID: <142135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Use version numbers if possible. I also wanted to be able to easily turn on debugging.

###### Things done
Use tags instead of commit hashes, make libnotify and debug compile options overridable
```
for hash in x27w90b06bgi3mpnb0608bk4kbif6kjz 5hnll6ym04gqgaqa4syg9grkw5cyxbfh c44zk08q26xv6z52x7xbi2f0gljmq40b ylwlpm0ipggq826q8i9jnac2drpq69ni; do /nix/store/$hash-cmusfm-0.4.1/bin/cmusfm; done
usage: /nix/store/x27w90b06bgi3mpnb0608bk4kbif6kjz-cmusfm-0.4.1/bin/cmusfm [init]

NOTE: Before usage with the cmus you should invoke this program with the
      `init` argument. Afterwards you can set the status_display_program
      (for more information see `man cmus`). Enjoy!
usage: /nix/store/5hnll6ym04gqgaqa4syg9grkw5cyxbfh-cmusfm-0.4.1/bin/cmusfm [init]

NOTE: Before usage with the cmus you should invoke this program with the
      `init` argument. Afterwards you can set the status_display_program
      (for more information see `man cmus`). Enjoy!
usage: /nix/store/c44zk08q26xv6z52x7xbi2f0gljmq40b-cmusfm-0.4.1/bin/cmusfm [init]

NOTE: Before usage with the cmus you should invoke this program with the
      `init` argument. Afterwards you can set the status_display_program
      (for more information see `man cmus`). Enjoy!
usage: /nix/store/ylwlpm0ipggq826q8i9jnac2drpq69ni-cmusfm-0.4.1/bin/cmusfm [init]

NOTE: Before usage with the cmus you should invoke this program with the
      `init` argument. Afterwards you can set the status_display_program
      (for more information see `man cmus`). Enjoy!
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142135
base-commit: 79be4cb011363dad056024932c9f77211b48f4ca
