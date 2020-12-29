From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Tue, 29 Dec 2020 09:15:46 +0000
Message-ID: <107666.c752006490@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666#issuecomment-752006490
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > This branch also includes the fix for fetch-kde-qt.sh from #104684. (But this could be omitted, if the "new" approach of downloading and hashing the archives is deemed more suitable)
> 
> What are the advantages of extracting the file hashes from HTML instead of hashing the downloaded files? I want to be sure the additional complexity is justified.

Basically it's just reduced load on the servers and not having to fetch the files before they're actually needed. And of course it's a way to actually validate the downloaded archive matches what the qt or kde team intended to provide.
So, still.. maybe it's not necessary.
