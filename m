From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.09] chromium: Backport various patches from nixos-unstable
Date: Sat, 02 Jan 2021 18:55:06 +0000
Message-ID: <108231.c753515381@nixpkgs.nixlore.dev>
In-Reply-To: <108231@nixpkgs.nixlore.dev>
References: <108231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108231#issuecomment-753515381
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108231` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- chromium

  4 packages built:

- chromedriver
- google-chrome-dev
- selendroid
- selenium-server-standalone

`chromium` seems to have failed to build thanks to a lack of space, but I have sufficient space in my disk :thinking:. I am having the same issue building other big packages, so it may be something that I need to configure in `nixpkgs-review` or some other issue:
```
  tar: chromium-87.0.4280.66/storage: Cannot mkdir: No space left on device
  tar: chromium-87.0.4280.66/storage/common/database/database_connections.h: Cannot open: No such file or directory
  tar: chromium-87.0.4280.66/storage: Cannot mkdir: No space left on device
  tar: chromium-87.0.4280.66/storage/common/database/database_connections_unittest.cc: Cannot open: No such file or directory
  tar: chromium-87.0.4280.66/storage: Cannot mkdir: No space left on device
  tar: chromium-87.0.4280.66/storage/common/database/OWNERS: Cannot open: No such file or directory
  tar: chromium-87.0.4280.66/storage: Cannot mkdir: No space left on device
  tar: chromium-87.0.4280.66/storage/common/database/database_identifier.cc: Cannot open: No such file or directory
  tar: Exiting with failure status due to previous errors
```
