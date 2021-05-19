From: "TaiBa131" <TaiBa131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rmapi: 0.0.13 -> 0.0.15
Date: Wed, 19 May 2021 10:59:25 +0000
Message-ID: <123665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123665
X-GitHub-Login: TaiBa131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remarkable **changed their API**, this broke rmapi (https://github.com/juruen/rmapi/issues/177)
juruen has released [v0.0.15](https://github.com/juruen/rmapi/releases/tag/v0.0.15).

For the moment, **the application is broken on all channels**: 20.09 and on unstable. (20.03 not having rmapi)

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: rmapi

current version: 0.0.13
desired version: 0.0.15

###### Notify maintainers

maintainers:
@NickHu
@kalbasit

###### Note for maintainers
Maybe the [change of API url](https://github.com/juruen/rmapi/commit/19b88d9caf66d1af4d04fb46fedf339d4462cd9d) should be backported to 20.09 somehow.

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123665
