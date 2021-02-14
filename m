From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket CS
Date: Sun, 14 Feb 2021 11:37:08 +0000
Message-ID: <102704.c778765352@nixpkgs.nixlore.dev>
In-Reply-To: <102704@nixpkgs.nixlore.dev>
References: <102704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102704#issuecomment-778765352
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note. Reading [how Racket CS builds](https://github.com/racket/racket/blob/master/build.md#16-more-instructions-building-racket-cs-and-racket-bc) stumbled upon the following (emphasis mine):

> Building Racket CS requires either an existing Racket or pb (portable bytecode) boot files for Chez Scheme. By default, pb boot files are **downloaded from a separate Git repository** by `make`

This probably needs to be worked-around...
