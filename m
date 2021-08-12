From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable ikheaders as optional module
Date: Thu, 12 Aug 2021 05:32:46 +0000
Message-ID: <126052.c897361236@nixpkgs.nixlore.dev>
In-Reply-To: <126052@nixpkgs.nixlore.dev>
References: <126052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126052#issuecomment-897361236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archlinux does this: 

```
CONFIG_DEBUG_INFO_BTF=y
CONFIG_PAHOLE_HAS_SPLIT_BTF=y
CONFIG_DEBUG_INFO_BTF_MODULES=y
```

they also enable ikheaders but I think this is no longer necessary since ebpf tooling should now support BTF for the most part.
