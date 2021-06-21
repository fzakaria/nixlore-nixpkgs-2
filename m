From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Mon, 21 Jun 2021 13:10:48 +0000
Message-ID: <111616.c865020500@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-865020500
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build some packages to see if something else broke if you resolve the merge conflict.

That's very nice, but there's already a Hydra jobset in https://hydra.nixos.org/jobset/nixpkgs/glibc-2.33#tabs-evaluations (please don't be confused by the -11000 that happened after I based this from staging-next to staging and most of them are aborted builds). I haven't found any other issues, but in case you want to take a second look, that'd be helpful as well :) 

> Needs update to glibc-2.33-45-g58b90461ae.

I'm aware that the CVE we recently patched for 2.32 isn't fixed here and yes, I'm planning to do it before merging, however I'd prefer to get some reviews on the approach I've taken to fix stdenv bootstrap with this glibc so I know I'm on the right track in general :)
