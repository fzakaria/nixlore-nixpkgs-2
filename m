From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: enable parallel building
Date: Tue, 15 Feb 2022 21:35:59 +0000
Message-ID: <160208.c1040817868@nixpkgs.nixlore.dev>
In-Reply-To: <160208@nixpkgs.nixlore.dev>
References: <160208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160208#issuecomment-1040817868
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat wondering if there is something interesting adjacent to SpectrumOS that needs ZBar…

@delroth It is clear that by now neither opt-in nor opt-out is a good solution (initially when parallel building was added, the chosen double-opt-in method was completely absurd, but that's what we ended up with, Nix* is not good at making large decisions in a reasonable way). By now, here and not only here we need at least the known-yes/known-no/no-data separation so that the local policies can be adjusted according to risk tolerance.
