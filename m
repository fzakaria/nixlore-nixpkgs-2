From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.15.99 freezes at i915 module loading, breaks boot
Date: Mon, 13 Mar 2023 18:42:49 +0000
Message-ID: <220914.c1466731458@nixpkgs.nixlore.dev>
In-Reply-To: <220914@nixpkgs.nixlore.dev>
References: <220914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220914#issuecomment-1466731458
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i7-2600 affected. linux 5.15.97 not affected.

Putting i915 in `boot.blacklistedModules` allows booting anyways with no iGPU functionality, so it *is* i915.

Now trying newer kernel versions.
