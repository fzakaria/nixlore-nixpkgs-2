From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces broken executables
Date: Sun, 25 Oct 2020 14:17:16 +0000
Message-ID: <101490.c716155538@nixpkgs.nixlore.dev>
In-Reply-To: <101490@nixpkgs.nixlore.dev>
References: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490#issuecomment-716155538
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking this down further, I found that gold will link with musl with the exact arguments if I run the glibc build of gold. The musl linked version of gold fails with `fatal error: hello: No error information`.
