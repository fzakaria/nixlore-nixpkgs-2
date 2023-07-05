From: "chronicc" <chronicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-keyboard
Date: Wed, 05 Jul 2023 18:06:33 +0000
Message-ID: <241423.c1622237471@nixpkgs.nixlore.dev>
In-Reply-To: <241423@nixpkgs.nixlore.dev>
References: <241423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241423#issuecomment-1622237471
X-GitHub-Login: chronicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround I am using the 6.3 kernel with

```nix
boot.kernelPackages = pkgs.linuxPackages_6_3;
```
