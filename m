From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sat, 05 Mar 2022 21:29:05 +0000
Message-ID: <156096.c1059833824@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#issuecomment-1059833824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.systemd-boot` succeeded.

`nixosTests.systemd` couldn't run, due to `/nix/store/i3axx4kkdbfl01r0dfsps9qnj8biryxh-python3.9-scikit-build-0.12.0.drv` being broken right now. However, this has been sufficiently tested previously.

Let's get this into staging.
