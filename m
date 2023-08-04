From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: update application description
Date: Fri, 04 Aug 2023 21:29:31 +0000
Message-ID: <247173.c1666198832@nixpkgs.nixlore.dev>
In-Reply-To: <247173@nixpkgs.nixlore.dev>
References: <247173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247173#issuecomment-1666198832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can close this and open an issue instead if that's preferred.

No need to open an issue.
The purpose of an issue is distinct from a PR.

> 
> If I understand you correctly, the problem is that updating an already installed package won't change its license metadata.

The `meta` field must be accurate. 

If I package a software whose 1.0 is GPL but the 1.1 is BSD, it makes no sense to change the license of 1.0.

On the other hand, if you are merely fixing up a wrong metainfo, say the 1.1 is BSD but we marked GPL, then the change is most welcome.

> presumably, few enough people are troubled by the wrong license data

Well, nix provides access to each and every past commit of nixpkgs. This is useful for data hoarding and [software preservation](https://www.softwareheritage.org/2020/06/18/welcome-nixpkgs/)

> , so I see little reason to overcomplicate things.

Fair. I want only to know if the info was accurate.
