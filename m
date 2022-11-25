From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Zero_Hydra_Failures?=
Date: Fri, 25 Nov 2022 17:54:56 +0000
Message-ID: <199919.c1327751023@nixpkgs.nixlore.dev>
In-Reply-To: <199919@nixpkgs.nixlore.dev>
References: <199919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199919#issuecomment-1327751023
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bump your Nix version, or disable the sandbox temporarily.

Sandbox is already disabled:
```
$ grep "sandbox =" /etc/nix/nix.conf
sandbox = false
$ nix --version
nix (Nix) 2.10.1
```
