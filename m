From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 11:20:56 +0000
Message-ID: <160061.c1178872108@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1178872108
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong :-1: on this. We should not invent yet another undiscoverable ad-hoc configuration mechanism to work around the lack of a configuration mechanism in flakes. Flake inputs are not intended to pass configuration data around and we should not start using them for that.

We should address the flake configuration issue at some point (probably after stabilising current flakes), but ideally in a standardized, discoverable way.
