From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Fri, 22 Jul 2022 06:51:25 +0000
Message-ID: <164685.c1192244856@nixpkgs.nixlore.dev>
In-Reply-To: <164685@nixpkgs.nixlore.dev>
References: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685#issuecomment-1192244856
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to hear! Yeah, cache invalidation... one of the hard things in IT. I guess there isn't a general fix to your problem. NixOS tends to avoid the user's home directory (unless you plug in home-manager) and in particular deleting potentially stale files sounds risky. Is there anything left open? Otherwise I'd suggest you close the issue.
