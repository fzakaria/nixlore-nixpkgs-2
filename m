From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk should point to the latest LTS
Date: Mon, 08 Feb 2021 18:56:58 +0000
Message-ID: <112428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112428
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name

`nix search` name: dotnet-sdk

current version: 2.1.810
desired version: 3.1.11

###### Notify maintainers

maintainers: @kuznero

###### Note for maintainers

dotnet-sdk should be updated to 2.1.24, 3.1.11 and 5.0.2, respectively.

More importantly, I think Microsoft now recommends to use version 3 as the default LTS. So, perhaps `nixpkgs.dotnet-sdk` should point to that version instead (if not to 5.0 directly).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112428
