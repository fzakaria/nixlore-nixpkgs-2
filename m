From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Thu, 04 Aug 2022 14:34:39 +0000
Message-ID: <181347.c1205343377@nixpkgs.nixlore.dev>
In-Reply-To: <181347@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#issuecomment-1205343377
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, thanks! However, you have to convert the `description = ` fields to Markdown to resolve the conflicts.

We should definitely add an alias through `mkRenamedOptionModule`. We have Kernel support for SGX since https://github.com/NixOS/nixpkgs/pull/153525:

```console
# zcat /proc/config.gz | grep "SGX"
CONFIG_X86_SGX=y
CONFIG_X86_SGX_KVM=y
```
