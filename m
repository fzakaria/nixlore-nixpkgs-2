From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 13:10:09 +0000
Message-ID: <173987.c1134659310@nixpkgs.nixlore.dev>
In-Reply-To: <173987@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#issuecomment-1134659310
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak actually it isn't easy (for me), since I cannot test it. I don't have 32bit hardware anymore. 
From the project
>You NEED a 32-bit subsystem to run and build Box86. Box86 is useless on 64-bit only systems. Also, you NEED a 32-bit toolchain to build Box86. A toolchain that only supports 64-bit will not compile Box86, and you'll get errors (typically on aarch64, you get "-marm" not recognized, and you'll need a multiarch or chroot environment).

I managed to (cross)compile it for i686. It probably builds for armv7l, too, but I cannot test it.
