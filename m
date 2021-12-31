From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: fails to connect to last.fm with DNS lookup failures
Date: Fri, 31 Dec 2021 21:11:46 +0000
Message-ID: <151550.c1003451991@nixpkgs.nixlore.dev>
In-Reply-To: <151550@nixpkgs.nixlore.dev>
References: <151550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151550#issuecomment-1003451991
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I'd guess if it can't read the SSL certificate store, things would go sideways too. (Edited to note:) I believe the PR referenced above should fix this, too.
