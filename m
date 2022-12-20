From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin becomes unresponsive, upstream bug?
Date: Tue, 20 Dec 2022 09:01:36 +0000
Message-ID: <206868.c1359032474@nixpkgs.nixlore.dev>
In-Reply-To: <206868@nixpkgs.nixlore.dev>
References: <206868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206868#issuecomment-1359032474
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With mesa-22.2.5 it's still broken?

As far as I understand yes. Further upstream, they assert that 22.3.0 will contain the fix: https://gitlab.freedesktop.org/mesa/mesa/-/issues/7674#note_1680853

I have to add that I'm not completely convinced yet that this is the whole story of the bug, because I have two Lenovo ThinkPads with nearly identical config, and on one I experience the bug and on the other one, not. This may be because I'm using one of them more, though. Long story short, it would be good if other people on Nixos can confirm they experience this bug on up-to-date nixos-unstable or nixos-22.11 and KDE.
