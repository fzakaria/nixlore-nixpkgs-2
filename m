From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 30 Jan 2021 21:25:51 +0000
Message-ID: <105026.c770283259@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770283259
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is likely that we will unblock python2 (and everything that somehow depends on it) by using autoconf 2.71 that was release two days ago. It contains [this fix](http://git.savannah.gnu.org/gitweb/?p=autoconf.git;a=commit;h=de36ccf6637974f4faba3747813d38ee46e77d69) which pretty much sounds like it fits https://nix-cache.s3.amazonaws.com/log/36pb8sw59k1v394r17yhcwys9ilk3cv5-python-2.7.18.drv.

I am building that locally now to verify.
