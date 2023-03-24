From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: latest compatible kernel is 6.1 rather than 6.2
Date: Fri, 24 Mar 2023 20:41:53 +0000
Message-ID: <222942.c1483382774@nixpkgs.nixlore.dev>
In-Reply-To: <222942@nixpkgs.nixlore.dev>
References: <222942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222942#issuecomment-1483382774
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > If it is an arch-specific issue with latest stable kernel version, surely OpenZFS project would be willing to accept the change upstream?
> > 
> > 
> > BTW, this is not an arch-issue breakage, it's a GPL symbol breakage in the latest stable kernel (6.2.8) which was backported from 6.3.
> 
> Sorry, I saw the Nix changes and I assumed it was something broken with aarch on 6.2

No worries, see the alternative in #222946. :)
