From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Sat, 17 Sep 2022 19:46:16 +0000
Message-ID: <189676.c1250130595@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1250130595
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we remove these assertions now?

I reworded it since configuring through `boot.initrd.luks.devices.<name>.fido2` is still not supported.
