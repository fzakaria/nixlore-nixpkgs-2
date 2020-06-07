From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Sun, 07 Jun 2020 23:19:39 +0000
Message-ID: <89582.c640294822@nixpkgs.nixlore.dev>
In-Reply-To: <89582@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#issuecomment-640294822
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe `--disable-sjlj-exceptions` is necessary to cross compile rust on i686 - at least is with the binary releases. It might make sense to be able to customize the exception type in the platform config?

i686 is 32bit and that’s where this patch leaves sjlj enabled. It only does not force enable sjlj on x86_64.
