From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 10:31:18 +0000
Message-ID: <150807.c994644279@nixpkgs.nixlore.dev>
In-Reply-To: <150807@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#issuecomment-994644279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw you can also use [nix-update](https://github.com/Mic92/nix-update/) to automatically update the checksum:

```
$ cd nixpkgs
$ nix-update --build beamPackages.hex
```

That worked for me for this particular update. 

If you have a lot of derivation to build, you might be on a branch not build by hydra yet?
