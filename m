From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs/zfsUnstable: 2.1.13/2.2.0-rc5 -> 2.2.0
Date: Sat, 14 Oct 2023 22:50:16 +0000
Message-ID: <261047.c1763200705@nixpkgs.nixlore.dev>
In-Reply-To: <261047@nixpkgs.nixlore.dev>
References: <261047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261047#issuecomment-1763200705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this PR only breaks py-libzfs. This library doesn't seem used inside of nixpkgs.
> 
> Looking at the available tags, this python library isn’t up to date in nixpkgs with the latest stable or RC versions. I’d be inclined to move forward with this PR and fix py-libzfs in another PR, unless others feel strongly it should be fixed here.

Let's mark it broken in this PR then.
