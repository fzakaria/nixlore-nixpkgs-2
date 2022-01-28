From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Fri, 28 Jan 2022 14:42:28 +0000
Message-ID: <156071.c1024288148@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1024288148
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I am using this command for the tests, in my local nixpkgs.
```bash
nix-build . -A nixosTests.installer.bcachefsMulti
nix-build . -A nixosTests.installer.bcachefsSimple
```
