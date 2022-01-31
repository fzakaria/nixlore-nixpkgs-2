From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Mon, 31 Jan 2022 22:34:02 +0000
Message-ID: <122420.c1026280014@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1026280014
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest re mknodat (@LionsAd let's wait on feedback before proceeding further with modifications to this portion, it may be a much simpler change for me to do if they're okay with my approach):

https://lists.gnu.org/archive/html/qemu-devel/2022-01/msg06735.html

If that works for them, then the dirent changes are the main outstanding thing.
