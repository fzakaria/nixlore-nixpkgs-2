From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.19.3 -> 1.20.1
Date: Sat, 03 Oct 2020 19:21:16 +0000
Message-ID: <98476.c703152839@nixpkgs.nixlore.dev>
In-Reply-To: <98476@nixpkgs.nixlore.dev>
References: <98476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98476#issuecomment-703152839
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I deferred the debate to this thread since I don't have a strong opinion about it (all of my systems are already using a recent version of `release-20.09`).

However we have people here experiencing this issue and I actually established a backport-by-default policy for `matrix-synapse` about a year ago, so I'm fine with it and would take care of it now.

While some clients seem to have issues with v1.20.0 now, we shouldn't forget that (1) the client violated the protocol and (2) the most famous example (fluffychat) has fixed the issue already[1].

[1] https://github.com/matrix-org/synapse/issues/6766#issuecomment-614828363
