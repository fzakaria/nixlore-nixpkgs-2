From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Fri, 28 Jul 2023 22:12:48 +0000
Message-ID: <245931.c1656381757@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656381757
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. hmm. There is most definetly something wrong with how its pulling dependencies. Just look at [the OfBorg logs for "ns-usbloader.passthru.tests on aarch64-linux"](https://logs.ofborg.org/?key=nixos/nixpkgs.245931&attempt_id=4b6cf273-382d-41a6-b6d4-a5ab1d40ce39).

```
error: hash mismatch in fixed-output derivation '/nix/store/qidgfnjhiwi9dyiacrcmbc73m6ifi0h5-ns-usbloader-7.0-maven-deps.drv':
         specified: sha256-vXZAlZOh9pXNF1RL78oQRal5pkXFRKDz/7SP9LibgiA=
            got:    sha256-xC+feb41EPi30gBrVR8usanVULI2Pt0knztzNagPQiw=
```

I am not sure what is going on.
