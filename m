From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.0.3 -> 4.0.4
Date: Fri, 07 Apr 2023 23:06:29 +0000
Message-ID: <224662.c1500712751@nixpkgs.nixlore.dev>
In-Reply-To: <224662@nixpkgs.nixlore.dev>
References: <224662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224662#issuecomment-1500712751
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ruby 3.0.6 still needs to be backported to 22.11: #224647
> 
> Does that mean that #224647 needs to be merged first?

From my understanding it does not, the security issue this upgrade fixes is independent from the Ruby upgrade. To put it differently [CVE-2023-28853](https://github.com/mastodon/mastodon/security/advisories/GHSA-38g9-pfm9-gfqv) is fixed even without the Ruby 3.0.6 update (which is still needed but not for this upgrade).
I intend to review/test this later this weekend but feel free to merge it sooner.
