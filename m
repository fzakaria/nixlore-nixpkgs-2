From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.3 -> 7.3.4
Date: Wed, 25 Nov 2020 18:32:53 +0000
Message-ID: <104794.c733881112@nixpkgs.nixlore.dev>
In-Reply-To: <104794@nixpkgs.nixlore.dev>
References: <104794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104794#issuecomment-733881112
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit over an hour ago I received good news from the Grafana support:

> We had some release issues yesterday and mistakenly multiple version of grafana was pushed to the dl servers. Someone apparently downloaded these versions before the were publicly listed which resulted in them being cached on 3 CDN nodes.
> 
> The CDN nodes have been refreshed and all nodes should now have the correct version. Thanks for reporting this issue, we are going to improve our release pipeline to minimize the risk of this happening again in th
e future.

So hopefully ofborg should be fine now :)

@GrahamcOfBorg test grafana
