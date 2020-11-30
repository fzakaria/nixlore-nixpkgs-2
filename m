From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any reason not to support CONFIG_CRYPTO_DEV_CCP by default?
Date: Mon, 30 Nov 2020 08:26:11 +0000
Message-ID: <97962.c735634736@nixpkgs.nixlore.dev>
In-Reply-To: <97962@nixpkgs.nixlore.dev>
References: <97962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97962#issuecomment-735634736
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto It's enabled on Debian: https://salsa.debian.org/kernel-team/linux/-/blob/4ebea8b2e3422f03a2b0d8f0418cd318edaff2c8/debian/config/kernelarch-x86/config#L395

both `config/config` and `config/kernelarch-x86/config` need to be consulted
