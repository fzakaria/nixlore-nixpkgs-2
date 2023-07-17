From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened: remove gcc10 override
Date: Mon, 17 Jul 2023 17:06:45 +0000
Message-ID: <243600.r1533269566@nixpkgs.nixlore.dev>
In-Reply-To: <243600@nixpkgs.nixlore.dev>
References: <243600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243600#pullrequestreview-1533269566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is breaking like this when trying to build 4.14:
```
linux-config> GOT: #
linux-config> GOT: # configuration written to .config
linux-config> GOT: #
linux-config> GOT: make: Leaving directory '/build/linux-4.14.320'
linux-config> warning: unused option: ARM_KPROBES_TEST
linux-config> warning: unused option: FW_LOADER_COMPRESS
linux-config> error: unused option: GCC_PLUGIN_LATENT_ENTROPY
linux-config> warning: unused option: GCC_PLUGIN_STRUCTLEAK
linux-config> warning: unused option: GCC_PLUGIN_STRUCTLEAK_BYREF_ALL
linux-config> warning: unused option: INET_DIAG_DESTROY
linux-config> warning: unused option: INET_MPTCP_DIAG
linux-config> warning: unused option: INET_RAW_DIAG
linux-config> warning: unused option: INET_TCP_DIAG
linux-config> warning: unused option: INET_UDP_DIAG
linux-config> warning: unused option: IO_STRICT_DEVMEM
linux-config> warning: unused option: RUNTIME_TESTING_MENU
linux-config> warning: unused option: STRICT_DEVMEM
linux-config> warning: unused option: USB_DEBUG
linux-config> warning: unused option: VBOXGUEST
linux-config> warning: unused option: XFS_ONLINE_SCRUB

```
