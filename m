From: "mig4ng" <mig4ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevpn: 1.1.34 -> 1.1.35
Date: Thu, 03 Aug 2023 09:47:30 +0000
Message-ID: <246877.r1560681895@nixpkgs.nixlore.dev>
In-Reply-To: <246877@nixpkgs.nixlore.dev>
References: <246877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246877#pullrequestreview-1560681895
X-GitHub-Login: mig4ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested building it using the instruction above:
```
nix-build -A kubevpn https://github.com/r-ryantm/nixpkgs/archive/ec4c864edddba0d234d2c20e7cd002d98a534ee3.tar.gz
```

Also tested by doing this:
```
git clone git@github.com:r-ryantm/nixpkgs.git --depth 1 --branch auto-update/kubevpn
cd nixpkgs
nix build .#kubevpn
```

And then testing the binary to see if everything is working.

I also removed the sha256 and vendorHash and built it again to retrive and validate the hashes. There is probably and easier way to validate those. If you know how please do tell me.

Thanks @ryantm for making this bot, helping me maintain the package ❤️

Reviewed-by: mig4ng <mig4ng@users.noreply.github.com>
