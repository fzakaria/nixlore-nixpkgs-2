From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 13 Aug 2022 08:44:40 +0000
Message-ID: <167388.c1214024974@nixpkgs.nixlore.dev>
In-Reply-To: <167388@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#issuecomment-1214024974
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a NixOS test to hopefully quench worries, but it doesn't actually pass. Logiops is accepting a completely invalid configuration: ([log of build of `pn0zlc8089325nfnvfjs3z2ni0lml4gw-vm-test-run-logiops.drv`](https://i.ckie.dev/1VqQyqT.txt
), better to `curl` it for ANSI colors)

cc @DavHau if you wanna review the lib part ([reason](https://github.com/DavHau/fromYaml))
