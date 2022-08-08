From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request `command-not-found` flake nix expression evaluation caching with `nix shell`
Date: Mon, 08 Aug 2022 18:23:32 +0000
Message-ID: <185692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185692
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By setting `NIX_AUTO_RUN` [`command-not-found`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/command-not-found/command-not-found.pl) can automatically install packages with `nix-shell -p <package>`.

It would be nice to instead have the option to run `nix shell nixpkgs#X` to take advantage of flake's nix expression evaluation caching [0].

[0] https://www.tweag.io/blog/2020-06-25-eval-cache/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185692
