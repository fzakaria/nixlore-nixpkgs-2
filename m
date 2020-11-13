From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Fri, 13 Nov 2020 07:55:02 +0000
Message-ID: <103156.c726584154@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-726584154
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, what if we had both options available to the users? Can we have this package as well, perhaps under `tor-browser-bundle-bin-mutable` name?
> 
> I imagine there might be some people who would like to have a mutable Tor Browser installation (i.e. as close to the original Tor Browser). One use case is being able to update immediately via Tor Browser itself.

Agreed. With #103570 merged, I will close this pr and open a new one for a mutable variant of the tor browser bundle.
@yurkobb would you like to help maintain it, if it gets merged?
