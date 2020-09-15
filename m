From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Tue, 15 Sep 2020 00:46:14 +0000
Message-ID: <97871.c692393464@nixpkgs.nixlore.dev>
In-Reply-To: <97871@nixpkgs.nixlore.dev>
References: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871#issuecomment-692393464
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a sentiment for source builds but no rational arguments. The above arguments for building `twemoji-color-font` from source are reasonable.

We also have `twitter-color-emoji` package for a bitmap version of the font (using build system from Noto). That artefact is not available upstream so we need to build it ourselves, unless we want to depend on Fedora.
