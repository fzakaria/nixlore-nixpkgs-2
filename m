From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Fri, 04 Feb 2022 18:19:59 +0000
Message-ID: <158070.c1030237278@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1030237278
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've talked to upstream (via https://chat.gnuradio.org/#/room/#gnuradio:gnuradio.org) only about 3.10, where they indicated that it should be a dependency (and is in fact one for the official Ubuntu packages).

That said, you're right that it's only used by a subset of blocks, and thus that one could reasonably choose to make those blocks optional.
