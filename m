From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.15.99 freezes at i915 module loading, breaks boot
Date: Mon, 13 Mar 2023 11:12:42 +0000
Message-ID: <220914.c1465945992@nixpkgs.nixlore.dev>
In-Reply-To: <220914@nixpkgs.nixlore.dev>
References: <220914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220914#issuecomment-1465945992
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paulwalker-dev I can confirm that giving the `nomodeset` cmdline indeed fixes the boot. So this appears to be more related to the i915 module not loading correctly and freezing, thus blocking the loading of later modules.

My affected graphics chip: Intel HD 4400 on a core i7-4600U

Kernel 6.2.3 is booting just fine. I'll try earlier and later releases of the 5.15.x branch next.
