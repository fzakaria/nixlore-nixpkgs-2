From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] [20.09] perlPackages.Mojolicious: 8.58 -> 9.17
Date: Wed, 21 Apr 2021 09:09:27 +0000
Message-ID: <119417.c823907895@nixpkgs.nixlore.dev>
In-Reply-To: <119417@nixpkgs.nixlore.dev>
References: <119417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119417#issuecomment-823907895
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stigtsp here's my attempt to backport, though I think its rather big... thinking
> 
> Might be _too_ big even, since it does introduce some new (backported) packages as a result of dependency bumps...

Nice effort! But yes, I think you're right, it seems like there are quite big major version bumps.

Mojolicious 9.x also removes some deprecated features, this might cause unexpected problems for users of mojo depending on stable. (Just had this issue at $work)

Hm, on second thought I'm not sure how severe the security issue is either. I cannot find any advisory, or impact assessment.

Any thoughts? @mweinelt @aanderse @SuperSandro2000
