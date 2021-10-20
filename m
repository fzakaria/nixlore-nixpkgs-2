From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Wed, 20 Oct 2021 09:46:19 +0000
Message-ID: <142259.c947505358@nixpkgs.nixlore.dev>
In-Reply-To: <142259@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#issuecomment-947505358
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've switched to unpackСmd.

> I wanted to say that it is not necessary in principle to leave the second binary

Note that `bin/tonelib-gfx` is not in the .deb: it is created in our `installPhase`. I can remove it if you are OK with this.
