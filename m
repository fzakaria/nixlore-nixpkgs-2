From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.61.2 -> 0.63.0
Date: Tue, 12 Jul 2022 09:39:51 +0000
Message-ID: <181132.c1181546341@nixpkgs.nixlore.dev>
In-Reply-To: <181132@nixpkgs.nixlore.dev>
References: <181132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181132#issuecomment-1181546341
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should set `mesonBuildType` to `debugoptimized` or `release` for wayland-protocols, I think.

And probably reconsider our default of "plain", because I don't think it's a good idea to be building all our packages that use Meson with `-O0` by default.

([Upstream docs](https://mesonbuild.com/Builtin-options.html#core-options))
