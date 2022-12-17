From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.1.0 -> 7.2.0
Date: Sat, 17 Dec 2022 19:34:49 +0000
Message-ID: <206163.c1356405118@nixpkgs.nixlore.dev>
In-Reply-To: <206163@nixpkgs.nixlore.dev>
References: <206163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356405118
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is awful, but a search for it will (now) immediately bring up this PR:
```
qemu-kvm: Could not install MSR_CORE_THREAD_COUNT handler: Success
```
Wrapping QEMU to check if it's running on a 64-bit kernel of the affected version sounds quite annoying to do, for such a niche use case (running i686 ~nixos tests~ <ins>VMs</ins> on x86_64 on out of date kernels)
