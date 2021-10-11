From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kernel modules have ballooned in size
Date: Mon, 11 Oct 2021 19:06:36 +0000
Message-ID: <140851.c940369470@nixpkgs.nixlore.dev>
In-Reply-To: <140851@nixpkgs.nixlore.dev>
References: <140851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140851#issuecomment-940369470
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My last few initrds have ballooned by about as much (14M -> 27M) and my boot partition is full again.

Honestly, I'd be in favour of disabling BTF by default (or even reverting the patch) with the next kernel bump.
