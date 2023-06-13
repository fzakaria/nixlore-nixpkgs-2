From: "dio-rz" <dio-rz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runCommand derivations have incorrect meta.position
Date: Tue, 13 Jun 2023 16:24:46 +0000
Message-ID: <237589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237589
X-GitHub-Login: dio-rz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I was trying to review just now the source code that 'rstudioWrapper' uses. When I hit source from nixos-search I was redirected to this link

[https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/build-support/trivial-builders/default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/build-support/trivial-builders/default.nix)

However after checking in [all-packages.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/top-level/all-packages.nix), I noticed that the expression that runs 'rstudioWrapper' is this one


https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/r-modules/wrapper-rstudio.nix

I'm not sure why this is happening, nor if the report should be here or in nixpkgs. In case I made a mistake, I would appreciate if you let me know so I can open another report.

Thank you very much for nixos-search, I can't imagine the Nix experience without this amazing search engine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237589
