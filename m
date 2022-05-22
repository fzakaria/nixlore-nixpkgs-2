From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: bump default dotnet version from 5 -> 6
Date: Sun, 22 May 2022 20:29:04 +0000
Message-ID: <173304.c1133971642@nixpkgs.nixlore.dev>
In-Reply-To: <173304@nixpkgs.nixlore.dev>
References: <173304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173304#issuecomment-1133971642
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 173304` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- depotdownloader
- formula
- <del>inklecate</del>

  2 packages built:

- jackett
- netcoredbg

---

  Logs of failed builds:

- <del>dotnet-runtime-3.1.21.log <https://github.com/NixOS/nixpkgs/files/8750215/dotnet-runtime-3.1.21.log></del>
- depotdownloader-2.4.5.log <https://github.com/NixOS/nixpkgs/files/8750216/depotdownloader-2.4.5.log>
- formula-dotnet-2.0.log <https://github.com/NixOS/nixpkgs/files/8750217/formula-dotnet-2.0.log>

Edit: `inklecate` -> `dotnet-runtime-3.1.21` doesn't build on master either, so that's not a new failure. The others do work on master and are new failures though.
