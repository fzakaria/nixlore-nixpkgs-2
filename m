From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on slow ./configure
Date: Wed, 11 May 2022 04:47:04 +0000
Message-ID: <172133.c1123182272@nixpkgs.nixlore.dev>
In-Reply-To: <172133@nixpkgs.nixlore.dev>
References: <172133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172133#issuecomment-1123182272
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how `config.site` is going to help my cause?

As far as I can [tell](https://www.gnu.org/software/automake/manual/html_node/config_002esite.html), `config.site` are not about caching, they are about shared configuration, moral equivalent of `/etc/portage/make.conf` in Gentoo or `stdenv` in nixpkgs.

You are welcome to join discussion in #172395 and elaborate on what can go wrong with my current approach of caching results of standard autoconf/gnulib checks.
