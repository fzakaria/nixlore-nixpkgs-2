From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Mon, 22 May 2023 15:02:41 +0000
Message-ID: <233386.c1557381655@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1557381655
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How does syncthing handle `null` values?
> 
> it should ignore them because they are invalid.

That sounds great. To further improve this, we can filter those null values prior to generating the script.

> We'll revisit this when there's no emergency. Reverted for now.

I was, and still optimistic we can reach an agreement until the branch off - we are all responsive and engaged. Hence my response is a polite :-1:.

Also, there was a lot more to be said. For instance, I think that [my PR](https://github.com/NixOS/nixpkgs/pull/230196) might have also fixed the issue for @RaitoBezarius - as it makes the script iterate each attribute in `settings` individually.
