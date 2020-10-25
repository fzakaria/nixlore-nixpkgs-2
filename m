From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces broken executables
Date: Sun, 25 Oct 2020 15:53:20 +0000
Message-ID: <101490.c716169548@nixpkgs.nixlore.dev>
In-Reply-To: <101490@nixpkgs.nixlore.dev>
References: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490#issuecomment-716169548
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/musl/2018/04/26/4 indicates that glibc has a hacky workaround in posix_fallocate. That's why this shows up on musl and not glibc.
