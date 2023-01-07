From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Sat, 07 Jan 2023 17:07:37 +0000
Message-ID: <208614.c1374541527@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1374541527
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the failures on aarch64 are not new:
https://hydra.nixos.org/build/202124533
https://hydra.nixos.org/build/202185637

```
configure: error: platform "xen" is not supported for target CPU "arm64"
```
