From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest does not build on python310
Date: Wed, 24 Mar 2021 20:29:29 +0000
Message-ID: <116948.c806165983@nixpkgs.nixlore.dev>
In-Reply-To: <116948@nixpkgs.nixlore.dev>
References: <116948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116948#issuecomment-806165983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now builds on `python-unstable`
```
$ nix-build -A python310Packages.pytest
/nix/store/ad78bfk9r98r9f36iibmdybdinm517cj-python3.10-pytest-6.2.2
```
due to https://github.com/NixOS/nixpkgs/commit/252ae444165fe4be8c8b3e3fc42a1c4eb857d609 and https://github.com/NixOS/nixpkgs/pull/117452/commits/c61f65db1a6f3f97f6c978fc2c9065a4c4871488
