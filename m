From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Fri, 02 Dec 2022 12:59:31 +0000
Message-ID: <203908.r1202465143@nixpkgs.nixlore.dev>
In-Reply-To: <203908@nixpkgs.nixlore.dev>
References: <203908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203908#pullrequestreview-1202465143
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this in my own system, no fuses blown.

```console
╭─pedrohlc at desktop in /home/pedrohlc
╰─λ zgrep -P 'CRYPTO_DEV_CCP|AMD_MEM_ENCRYPT|KVM_AMD_SEV|SEV_GUEST' /proc/config.gz
CONFIG_AMD_MEM_ENCRYPT=y
# CONFIG_AMD_MEM_ENCRYPT_ACTIVE_BY_DEFAULT is not set
CONFIG_KVM_AMD_SEV=y
CONFIG_SEV_GUEST=m
CONFIG_CRYPTO_DEV_CCP=y
CONFIG_CRYPTO_DEV_CCP_DD=m
CONFIG_CRYPTO_DEV_CCP_CRYPTO=m
# CONFIG_CRYPTO_DEV_CCP_DEBUGFS is not set
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
