From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wifi-hotspot: remove TKIP usage in create_ap
Date: Fri, 25 Aug 2023 16:10:25 +0000
Message-ID: <251191.c1693600130@nixpkgs.nixlore.dev>
In-Reply-To: <251191@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191#issuecomment-1693600130
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What breaks when this patch isn't applied?
> 
> Most likely hostapd will not start. Since this is generally an issue with linux-wifi-hotspot I've opened [lakinduakash/linux-wifi-hotspot#342](https://github.com/lakinduakash/linux-wifi-hotspot/pull/342) to track this upstream.
> 
> @ARizzo35 can you update this to use `patches = [(fetchpatch {...})]` to pull this in?

Yes, hostapd fails to start stating `invalid cipher name 'TKIP CCMP'`. I'll update this to use the upstream patch.
