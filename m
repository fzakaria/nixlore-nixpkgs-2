From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] magnifier: init (and new maintainer)
Date: Sat, 27 Aug 2022 02:15:31 +0000
Message-ID: <188449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188449
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

New package [magnifier](https://blog.trailofbits.com/2022/08/25/magnifier-an-experiment-with-interactive-decompilation/) for interactively editing llvm bitcode in a [repl](https://asciinema.org/a/vFbEK6CcHoPhYkDpSn2XD3fwE).

I intend to also package [rellic](https://github.com/lifting-bits/rellic) so that I can enable the UI mode for this package, but this is a good first step. Shout out to `zoiahorn` in the nixos irc for the help.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- No pkg tests
- No packages depend on this
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188449
base-commit: e97bb3fb6b9c5fff48247c15d19493839447a0e2
