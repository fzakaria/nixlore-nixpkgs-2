From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xmrig: FAILED TO APPLY MSR MOD, HASHRATE WILL BE LOW
Date: Wed, 17 Nov 2021 18:35:37 +0000
Message-ID: <146416.c971858698@nixpkgs.nixlore.dev>
In-Reply-To: <146416@nixpkgs.nixlore.dev>
References: <146416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146416#issuecomment-971858698
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick look I found the following relevant spots:

- https://github.com/xmrig/xmrig/blob/69590f9777a56cb1bcd32c39cfd1049a1c6348ad/src/crypto/rx/RxMsr.cpp#L158
- https://xmrig.com/docs/miner/randomx-optimization-guide/msr#configuration
- https://xmrig.com/docs/miner/config/cpu

I think you should create an issue upstream and link here so we could work together to figure this out. I don't even know what MSR is :man_shrugging:
