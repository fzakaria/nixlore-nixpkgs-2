From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Thu, 05 Aug 2021 22:13:58 +0000
Message-ID: <127925.c893847862@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-893847862
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running an older desktop with MBR here and I did not encounter the bug when upgrading.
Have you tried listing all devices in [`boot.loader.grub.devices`](https://search.nixos.org/options?channel=21.05&show=boot.loader.grub.devices&from=0&size=50&sort=relevance&query=grub) to overwrite any possible remnants?
