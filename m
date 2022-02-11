From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC transcoding does not work
Date: Fri, 11 Feb 2022 21:49:16 +0000
Message-ID: <152008.c1036654223@nixpkgs.nixlore.dev>
In-Reply-To: <152008@nixpkgs.nixlore.dev>
References: <152008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152008#issuecomment-1036654223
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > for everyone waiting for this to be fixed upstream
> 
> Is this an upstream issue, though? It seems like only our hardening is at fault. (In case this sounds rude: I couldn't find a better way to word this, and my apologies.)

No, you're right I wrongly used the word "upstream", I meant "in nixos"
Though in this case [they added hardening upstream](https://github.com/jellyfin/jellyfin/commit/dd8b9e9d2367893f2865d07dbe3a11c1adf6c631), but it only affect debian AFAIK, but they will probably have the same issues as us
