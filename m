From: "zmberber" <zmberber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptomator: Cannot mount vault as FUSE volume
Date: Tue, 31 Oct 2023 22:11:37 +0000
Message-ID: <256886.c1788107385@nixpkgs.nixlore.dev>
In-Reply-To: <256886@nixpkgs.nixlore.dev>
References: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886#issuecomment-1788107385
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.

Does somebody have some workaraound yet?

EDIT:  so what I am currently doing, which is really not ideal, is just mounting the webdav directory with rclone, which, well, uses FUSE.  so yeah rclone has no problems with using FUSE...
