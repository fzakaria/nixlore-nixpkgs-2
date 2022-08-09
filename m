From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl: 5.34.1 -> 5.36.0, perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457
Date: Tue, 09 Aug 2022 17:22:18 +0000
Message-ID: <176320.c1209657820@nixpkgs.nixlore.dev>
In-Reply-To: <176320@nixpkgs.nixlore.dev>
References: <176320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176320#issuecomment-1209657820
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some issues Arch had with their perl-5.36.0 bump: 
- https://archlinux.org/todo/pelr-5360-rebuild/

Relevant for claws-mail:
- https://github.com/archlinux/svntogit-packages/blob/packages/claws-mail/trunk/20cope_with_fix_for_1009149.patch
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1009473
