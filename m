From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Mon, 19 May 2025 20:43:55 +0000
Message-ID: <250003.c2892220605@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-2892220605
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this thread. I ran into this problem (running mirrored ZFS root on 2 LUKS volumes w/ systemd initrd) and so far none of the workarounds mentioned get past the ~90s "emergency mode" problem. I will keep poking and update if I'm able to find a workable solution.
