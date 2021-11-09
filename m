From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 15:28:33 +0000
Message-ID: <145194.c964259476@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#issuecomment-964259476
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build .#pkgsCross.raspberryPi.chicken` fails:

```ShellSession
$ nix log /nix/store/x503zkjmvxvhwz7y5dpd802gcnp6jyx6-chicken-5.2.0.drv | ix
http://ix.io/3Evw
```
