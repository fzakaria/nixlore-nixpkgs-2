From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.8 with kernel 6.4.10
Date: Mon, 04 Sep 2023 17:43:09 +0000
Message-ID: <249138.c1705573921@nixpkgs.nixlore.dev>
In-Reply-To: <249138@nixpkgs.nixlore.dev>
References: <249138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249138#issuecomment-1705573921
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
boot.kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest;
```

pulls kernel 6.5.1 and we are back in business.
