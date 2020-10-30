From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: random.trust_cpu=on to cut 10s from boot
Date: Fri, 30 Oct 2020 18:22:37 +0000
Message-ID: <102175.c719720962@nixpkgs.nixlore.dev>
In-Reply-To: <102175@nixpkgs.nixlore.dev>
References: <102175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102175#issuecomment-719720962
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details:

 * https://cateee.net/lkddb/web-lkddb/RANDOM_TRUST_CPU.html

As you won't find it as command line argument if it's in use in many other distros.

The change here makes it user-selectable without having to change the kernel in use.
