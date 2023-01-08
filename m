From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Sun, 08 Jan 2023 19:28:25 +0000
Message-ID: <204005.c1374909382@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1374909382
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be also related to me using a different kernel and the beta nvidia driver:

```
  boot.kernelPackages = pkgs.linuxPackages_xanmod;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
```
