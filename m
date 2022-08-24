From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_5_4: no REFCOUNT_FULL
Date: Wed, 24 Aug 2022 20:34:28 +0000
Message-ID: <188216.c1226281066@nixpkgs.nixlore.dev>
In-Reply-To: <188216@nixpkgs.nixlore.dev>
References: <188216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188216#issuecomment-1226281066
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel states as failed since the -config fails with:
```
error: unused option: GCC_PLUGINS
error: unused option: GCC_PLUGIN_LATENT_ENTROPY
error: unused option: GCC_PLUGIN_RANDSTRUCT
error: unused option: GCC_PLUGIN_RANDSTRUCT_PERFORMANCE
error: unused option: GCC_PLUGIN_STACKLEAK
error: unused option: GCC_PLUGIN_STRUCTLEAK
error: unused option: GCC_PLUGIN_STRUCTLEAK_BYREF_ALL
```
