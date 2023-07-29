From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales: locale-archive not reproducible
Date: Sat, 29 Jul 2023 13:48:09 +0000
Message-ID: <245360.c1656735391@nixpkgs.nixlore.dev>
In-Reply-To: <245360@nixpkgs.nixlore.dev>
References: <245360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245360#issuecomment-1656735391
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo for example uses the following: https://gitweb.gentoo.org/proj/locale-gen.git/tree/locale-gen

- `--no-archive` for parallel phase
- `--add-to-archive` for sequential phase

Would be nice if upstream glibc did it for us.
