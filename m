From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.12.1 -> 0.12.2
Date: Thu, 27 Aug 2020 14:10:31 +0000
Message-ID: <96257.r476760156@nixpkgs.nixlore.dev>
In-Reply-To: <96257@nixpkgs.nixlore.dev>
References: <96257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96257#pullrequestreview-476760156
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] reviewed the diff and commit messages
* [x] made sure ofBorg build succeeded for all applicable platforms
* [x] ran and tested the binaries
* [ ] ran nix-review without any failures
```
builder for '/nix/store/rsfz9s74znmjzm7fmpvj117s9j3vzj8d-electron-cash-4.0.14.drv' failed with exit code 1; last 10 log lines:
  /build/source/dist /build/source
  Processing ./Electron_Cash-4.0.14-py3-none-any.whl
  ...
  ERROR: Could not find a version that satisfies the requirement protobuf<3.9 (from Electron-Cash==4.0.14) (from versions: none)
  ERROR: No matching distribution found for protobuf<3.9 (from Electron-Cash==4.0.14)
builder for '/nix/store/fpi35mhypijbsb040rq05flwa0wn5jhn-electrum-4.0.2.drv' failed with exit code 1; last 10 log lines:
  ERROR: Could not find a version that satisfies the requirement dnspython<2.0 (from Electrum==4.0.2) (from versions: none)
  ERROR: No matching distribution found for dnspython<2.0 (from Electrum==4.0.2)
...
2 packages failed to build:
electron-cash electrum
```
Packages `electron-cash` and `electrum` seems to be failing but not due to this PR.

Reviewed-by: 1000101 <1000101@users.noreply.github.com>
