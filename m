From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Mon, 25 Apr 2022 22:35:15 +0000
Message-ID: <169600.r952519419@nixpkgs.nixlore.dev>
In-Reply-To: <169600@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#pullrequestreview-952519419
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been running this patch (a version from ~20 hours ago) since this morning and everything seems to be working good. I havent tested all the changes but my desktop isn't broken and its almost as if nothing happened. So, thats good enough for me. 

- I did test out the snippets thing in konsole. Its kool / more konvenient than having to make a file.
- Sixel graphics show up using `lsix`. Im not familiar with sixel graphics, but this just shows that it works
- Sometimes when I activate krunner, it appears in the top left of my screen (aligned against the panel which I have to the left). But upon reactivation, it appears in the top middle (the correct position). Not too sure if this issue is caused by this pr; in either case, its minor.

Also, I'm unable to really run `nixpkgs-review` (it would take too long; rebuilding plasma is already a lot). But overall, thanks

Reviewed-by: hqurve <hqurve@users.noreply.github.com>
