From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] spotify: 1.2.9.743.g85d9593d -> 1.2.11.916.geb595a67
Date: Mon, 26 Jun 2023 09:53:10 +0000
Message-ID: <238676.c1607112618@nixpkgs.nixlore.dev>
In-Reply-To: <238676@nixpkgs.nixlore.dev>
References: <238676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238676#issuecomment-1607112618
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mentioned right in Criteria for Backporting changes
> 
> > Services which require a client to be up-to-date regardless. (E.g. spotify, steam, or discord)
https://github.com/NixOS/nixpkgs/pull/44123

I think this is outdated. It used to be necessary because the URL from which we fetched spotify would only be valid for a limited time. I think I fixed this in #44123 though, so no backports necessary anymore.
