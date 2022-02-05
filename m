From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Sat, 05 Feb 2022 22:36:33 +0000
Message-ID: <158070.c1030709455@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1030709455
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar, I'm just now discovering something now that I presume you already knew (as the context makes your prior comment make a great deal more sense to me).

pyzmq is listed as a mandatory dependency in the upstream Debian packaging: https://github.com/gnuradio/gnuradio/blob/maint-3.10/.packaging/debian/control#L59

...but not listed at all in the upstream Fedora packaging at https://github.com/gnuradio/gnuradio/blob/maint-3.10/.packaging/fedora/gnuradio.spec (at least as of present date).

This smells to me like a bug in upstream's Fedora packaging, but I'm trying to get an explicit response as to whether one or the other is canonically correct.
