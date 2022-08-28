From: "usrfriendly" <usrfriendly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Sun, 28 Aug 2022 03:31:56 +0000
Message-ID: <188557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557
X-GitHub-Login: usrfriendly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This is a new package, potentially a duplicate of enyo-doom, which has been changed to "enyo-launcher" and has a different upstream repo, and three minor version releases since (from 2.02 to 2.05).
New Gitlab repo: https://gitlab.com/sdcofer70/enyo-launcher

I did not test for breaking dependent packages, as it has no dependent packages. I also only have access to x86_64-linux  on NixOS right now, so it's all I could test the build on.

###### Things done

- Built on platform(s)
  - [✅] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [✅ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [✅ ] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188557
base-commit: 91d7e09de0fd575ee42905e97e8d62ca7762058d
