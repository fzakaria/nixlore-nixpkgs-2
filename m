From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvlc-3.0.16: fails to build on `nixpkgs-unstable`, affects KDE Plasma 5
Date: Mon, 03 Jan 2022 12:12:30 +0000
Message-ID: <153284.c1004051211@nixpkgs.nixlore.dev>
In-Reply-To: <153284@nixpkgs.nixlore.dev>
References: <153284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153284#issuecomment-1004051211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the not-yet-merged patch from upstream?  I have no clue about the libcaca changes, but at least the patch looks like trivial renames:
https://code.videolan.org/videolan/vlc/-/merge_requests/889/diffs?commit_id=d35391caa03c046149e7fe2497f51bf59ed8551d

To me that sounds better than reverting the update (though my information is very limited):
> (side note, the beta20 libcaca update fixes several security issues).
