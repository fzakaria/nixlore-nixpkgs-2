From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Thu, 28 Jan 2021 17:40:05 +0000
Message-ID: <111020.c769255587@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769255587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann @NeQuissimus it seems that the linux/zfs update doesn't build cleanly. Could you try to fix it?

> > @blitz I don't think it's caused by the zfs update commit. Does it also happen on release-20.09?
> 
> No, there it's fine because the included ZFS version is still compatible with linuxPackages_latest (5.9.16).
