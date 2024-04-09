From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps4: Init at 4.0.4
Date: Tue, 09 Apr 2024 13:43:59 +0000
Message-ID: <256065.c2045214094@nixpkgs.nixlore.dev>
In-Reply-To: <256065@nixpkgs.nixlore.dev>
References: <256065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256065#issuecomment-2045214094
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 @iblech 

Hello! Could you help review a releated pr in #298505? As this pr seems staled.

I can verify a lot of other distros already using 4.0.4:

```console
❯ ssh arch sysctl --version
sysctl from procps-ng 4.0.4

❯ ssh kali sysctl --version
sysctl from procps-ng 4.0.4

❯ ssh alpine sysctl --version
sysctl from procps-ng 4.0.4

❯ ssh artix sysctl --version
sysctl from procps-ng 4.0.4

❯ ssh fedora sysctl --version
sysctl from procps-ng 4.0.3

❯ ssh gentoo sysctl --version
sysctl from procps-ng 3.3.17

❯ ssh nixos sysctl --version
sysctl from procps-ng 3.3.17

❯ ssh void sysctl --version
sysctl from procps-ng 4.0.4
```
