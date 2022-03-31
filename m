From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Thu, 31 Mar 2022 23:26:24 +0000
Message-ID: <166730.c1085227010@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#issuecomment-1085227010
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the extent we're preferring `.tests` now, a separate pass for finding
`installCheckPhase`s that should be converted to `passthru.tests` can be
made, but that's out of scope for this.

(and probably warrants a discussion if that's what we want...
I like having tests run as part of my build so I can't use broken
things :), although the separation is nice especially for long builds!)
