From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 03:49:18 +0000
Message-ID: <158245.c1034464481@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1034464481
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel `vicious` probably should not include such runtime dependencies. For example, I'm using `vicious` with `pulseaudio`, so if `alsa-utils` is declared a dependency, I'd get a copy of `alsa-utils` which is not very useful to me.

In this case maybe just list `alsa-utils` to your config?
