From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.17.7 -> 4.18.5
Date: Fri, 28 Jul 2023 21:48:07 +0000
Message-ID: <244505.c1656366024@nixpkgs.nixlore.dev>
In-Reply-To: <244505@nixpkgs.nixlore.dev>
References: <244505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244505#issuecomment-1656366024
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appeared to succeed on ofborg.
> 
> This has me wondering if this is actually a parallelism-induced race condition in ceph's build and has nothing to do with the samba update.

That would indeed be a possible explanation, I was having issues figuring how samba or ZFS could have anything to do with that error.

I assume this means there is no regression regarding ceph caused by this PR and that the ceph issue is no longer blocking?
