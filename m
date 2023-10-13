From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 2.6.1
Date: Fri, 13 Oct 2023 04:42:17 +0000
Message-ID: <260133.c1760792143@nixpkgs.nixlore.dev>
In-Reply-To: <260133@nixpkgs.nixlore.dev>
References: <260133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260133#issuecomment-1760792143
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sign in is broken. It's very much still usable thou.
> > ```
> > 2023-10-10 14:57:44.621   [DBG] AuthenticationHandler.tryObtainTokenFromClipboard()
> > 2023-10-10 14:57:44.627   [DBG] AuthenticationHandler.acceptRedirectUrl()
> > 2023-10-10 14:57:44.627   [DBG] AuthenticationHandler.getTokenFromRedirectUrl()
> > 2023-10-10 14:57:44.627   [ERR] [AuthenticationHandler.getTokenFromRedirectUrl()] Invalid redirect url gh pr checkout 260133
> > ```
> > 
> > 
> > Seems like it is trying (and failing) to get the auth token from the clipboard, `gh pr checkout 260133` is my clipboard contents.
> 
> [It looks like a bug with TradingView](https://www.reddit.com/r/TradingView/comments/1223avp/comment/jdqrltg/?utm_source=share&utm_medium=web2x&context=3). Interestingly, sign in works just fine for me on KDE/Microsoft Edge.
> 
> **EDIT:** [This](https://www.reddit.com/r/TradingView/comments/1223avp/comment/jkcbhdw/?utm_source=share&utm_medium=web2x&context=3) comment is interesting: does it work with a different browser? Are you using GNOME/Wayland?

Also yea, scrolled down and copied it, and that seemed to work.
