From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub.pl: Do stat() last to not hang on hanging network FS
Date: Fri, 19 Jan 2024 18:28:52 +0000
Message-ID: <253488.c1900903913@nixpkgs.nixlore.dev>
In-Reply-To: <253488@nixpkgs.nixlore.dev>
References: <253488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253488#issuecomment-1900903913
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks acceptable to me, if you could update the comment.

@roberth Which comment / update in which way?

> Could you add a test? NixOS tests are well suited, as you can kill, say, an NFS host.

That would be nice, but I don't think I'll be able to get to that soon (currently busy trying to fix Ceph in #281858).
