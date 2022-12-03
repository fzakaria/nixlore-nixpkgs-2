From: "jarkkojs" <jarkkojs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Sat, 03 Dec 2022 20:20:47 +0000
Message-ID: <203908.c1336251369@nixpkgs.nixlore.dev>
In-Reply-To: <203908@nixpkgs.nixlore.dev>
References: <203908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203908#issuecomment-1336251369
X-GitHub-Login: jarkkojs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, make sure to have
```
CONFIG_CRYPTO_DEV_CC=m
CONFIG_KVM_AMD=m
```
to workaround fw loading issue
