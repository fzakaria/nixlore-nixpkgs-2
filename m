From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 22:19:27 +0000
Message-ID: <100177.c783716404@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783716404
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking through the PR that made these changes and I see concerns were raised (e.g. https://github.com/NixOS/nixpkgs/pull/86900/files#r422963713) but evidently didn't go beyond the release notes. Which, of course, are not exactly prominent in the documentation. I'm not asking for you or the other maintainers to take a particular action going forward, except to consider that there may be more to performing breaking changes than noting "we broke your setup" in the release notes.

I find myself in agreement with @flokli :

> "It doesn't work anymore, but if I change it to $this, it works again" isn't a sufficient explanation, sorry.
> 
> We need to assess the changes and the implications this has on people making use of it, and giving an appropriate heads-up in the release notes at least. If the tests needed updates, it's likely users configuration need changes, too.
