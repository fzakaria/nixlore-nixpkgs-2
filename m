From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3 fails to build with musl
Date: Mon, 26 Jul 2021 10:42:21 +0000
Message-ID: <131557.c886587071@nixpkgs.nixlore.dev>
In-Reply-To: <131557@nixpkgs.nixlore.dev>
References: <131557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131557#issuecomment-886587071
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of “recompile with `-fPIC`” is strange though, I wonder if there's an alternative fix which makes LTO work with musl as well? I feel like it should at least not be impossible…

Edit: seems like it should work, as [alpine uses LTO](https://github.com/alpinelinux/aports/blob/master/main/python3/APKBUILD), too.
