From: "adrianfilip" <adrianfilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] giter8 init at 0.16.1
Date: Mon, 20 Feb 2023 21:00:11 +0000
Message-ID: <217360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217360
X-GitHub-Login: adrianfilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

New package: [giter8](https://github.com/foundweekends/giter8) command line

###### Things done

- Built on platform(s)

  - [x] aarch64-darwin
- [x] Tested, as applicable:
-- [x] built the package locally with the command mentioned below and used it in another project
     nix-build -A giter8 -K
     Also used the created package in the nix-shell outside of a project
     nix-shell -p /nix/store/zkskcnp3rry5rni2yfhsbsmxrsy17fxg-giter8

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217360
base-commit: dde4603b489f5f8877942f6f6931ca839844e6e7
