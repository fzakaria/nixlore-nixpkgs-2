From: "AllanBlanchard" <AllanBlanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ocaml dune and dune subpackages coherence
Date: Tue, 15 Mar 2022 16:24:40 +0000
Message-ID: <164287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164287
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name

- `nix search` name: dune-site
    - current version: 2.9.3
    - desired version: 3.0.3
- `nix search` name: dune-private-libs
    - current version: 2.9.3
    - desired version: 3.0.3

Currently, it seems to me that there is no way to build a package that requires both Dune 3 and `dune-site`.

###### Notify maintainers

maintainers: @vbgl @marsam 

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164287
