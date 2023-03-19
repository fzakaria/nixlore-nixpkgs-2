From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity fails: cannot write to `/run/user/1000`
Date: Sun, 19 Mar 2023 12:04:16 +0000
Message-ID: <221992.c1475230380@nixpkgs.nixlore.dev>
In-Reply-To: <221992@nixpkgs.nixlore.dev>
References: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992#issuecomment-1475230380
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank Notably, it really is `user` not `usr`. Are you on NixOS? Perhaps I could try deleting the entire `/run/user/1000`?

Sorry, just a typo. Yes, I've tested it on NixOS:

https://user-images.githubusercontent.com/9713184/226173952-533618ad-c4d6-450d-8eea-0ed8605458fd.png

Meanwhile, I don't think deleting `/run/user/1000` is a good idea. And I'm honestly a maintainer of this package mainly for the macOS part. So maybe other maintainers could take a look at it?
