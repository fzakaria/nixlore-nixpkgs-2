From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.6 -> 16.2.7
Date: Thu, 09 Dec 2021 06:13:34 +0000
Message-ID: <149766.c989547489@nixpkgs.nixlore.dev>
In-Reply-To: <149766@nixpkgs.nixlore.dev>
References: <149766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149766#issuecomment-989547489
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to upgrade from 16.2.3 to 16.2.7 currently. The bug mentioned actually seems to be less of a problem (unless one has set the non-standard option) than bugs relating to mds'es being unable to startup at >=16.2.6, but my current tests show that this is also a problem in 16.2.7. Still working on it, I may be doing the upgrade wrong.
