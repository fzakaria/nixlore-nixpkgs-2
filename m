From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] installer images: Add available modules to stage-1 on ARM platforms
Date: Fri, 30 Jul 2021 17:23:01 +0000
Message-ID: <121720.c890040986@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720#issuecomment-890040986
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no explanation given in this PR, but was this was done to support 32-bit kernels on the RPi 4?

I guess it's for future (I hope) native armv7l builders (the ones that use qemu-kvm on aarch64).
