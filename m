From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Fri, 10 Dec 2021 04:28:11 +0000
Message-ID: <148779.c990609337@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-990609337
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now `zynaddsubfz` depends on `python2` because it depends on `mruby-zest`, which depends on an old version of `pugl`, that depends on `python2` to build. :sweat: 

https://github.com/mruby-zest/mruby-zest-build/commit/d13dc33d83ea15627081c870cae7a7d62a4080e5.

It looks like it just needs to be updated upstream to support a newer version of pugl.
