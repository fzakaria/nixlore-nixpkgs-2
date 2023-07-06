From: "brucearctor" <brucearctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Thu, 06 Jul 2023 06:44:44 +0000
Message-ID: <241825.c1623083115@nixpkgs.nixlore.dev>
In-Reply-To: <241825@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#issuecomment-1623083115
X-GitHub-Login: brucearctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This triggers over 5000+ rebuilds, thus can't go to `master`. Also, it will probably break a couple of hundreds packages as they have a constrain for urllib3<2.
>
> https://github.com/urllib3/urllib3/releases/tag/2.0.0

🤦 ; @fabaff , thanks!

1) Looks like I have a more to learn about where to merge this.  Will read the docs.  In case it helps place where I'm at in nix journey ... still figuring out the relation of release branches [ ex: 23.05 ] - if not point in time snapshots - to master.  Will start with https://github.com/NixOS/nixpkgs/blob/master/README.md and then find other.

2) Breaking other packages:  Are packages that tightly coupled?  Meaning is that a problem for the other packages to eventually fix?  Or would need to be part of a PR to make sure to fix the hundreds of other things that don't haven't updated their constraints to urllib3<3 -- any pointers for reading here?

LOL -->

https://github.com/NixOS/nixpkgs/commit/b53d78210594bac731001a3c45f4f8778a8f4c2d

and

https://github.com/NixOS/nixpkgs/commit/c033f340de6b9ea78cc5fbc3c296b99b27354dd5 [ a PR of yours ]

made it seem like upgrading versions was simple :-)
