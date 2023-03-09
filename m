From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Thu, 09 Mar 2023 05:51:48 +0000
Message-ID: <217249.c1461327776@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#issuecomment-1461327776
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Testing with `withPam = false` in `systemdStage1`
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer-systemd-stage-1.simple](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/withoutPam/installer-systemd-stage-1.simple.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.initrdNetwork](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/withoutPam/initrdNetwork.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.initrd-network-ssh](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/withoutPam/initrd-network-ssh.log)
- [[root@nixos:~/nixpkgs]# nix-build -A nixosTests.installer-systemd-stage-1.simpleSpecialised](https://github.com/filakhtov/test-proof-artifacts/blob/bd2dd505ee2301148289c8d4383e1c661b152a19/gh/nixos/nixpkgs/217249/withoutPam/installer-systemd-stage-1.simpleSpecialised.log)
