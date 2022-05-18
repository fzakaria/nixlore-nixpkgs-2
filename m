From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud24: init at 24.0.0
Date: Wed, 18 May 2022 10:13:20 +0000
Message-ID: <171736.c1129827396@nixpkgs.nixlore.dev>
In-Reply-To: <171736@nixpkgs.nixlore.dev>
References: <171736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171736#issuecomment-1129827396
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27, I am unclear on the reason for the eval-warning, but if you mean the one for nextcloud21 in default.nix, that is there due to end of life. As such, @aidalgol is correct in stating that you meant 22, not 32, but even then 22 is not yet eol, see the upstream support matrix. I would rather wait until july to execute that change.

Heh, now I see our misunderstanding :) 

I meant the change I did in e46bff9 .

Still, we should drop nextcloud22 rather soonish (i.e. before 22.05, otherwise we'll have EOLed software in 22.05 which is supported until the end of 2022).
