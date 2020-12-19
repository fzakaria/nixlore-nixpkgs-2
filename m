From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Sat, 19 Dec 2020 04:24:16 +0000
Message-ID: <107067.c748416940@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-748416940
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git checkout 91b8237b4839ca2e43c11ff3cc28606692748fff~1
$ nix build -f nixos -I nixos-config=vm.nix -I nixpkgs=$PWD config.system.build.vm
$ result/bin/run-nixos-vm
```
```
$ curl nixos.org
Redirecting to https://nixos.org/
```
---
```
$ git checkout 91b8237b4839ca2e43c11ff3cc28606692748fff
$ nix build -f nixos -I nixos-config=vm.nix -I nixpkgs=$PWD config.system.build.vm
$ result/bin/run-nixos-vm
```
```
$ curl nixos.org
curl: (6) Could not resolve host: nixos.org
```
