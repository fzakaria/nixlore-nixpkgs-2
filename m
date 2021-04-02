From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 00:37:16 +0000
Message-ID: <112477.c812252044@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-812252044
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review or ofborg is not building any of those packages by default. I think we need recurseIntoAttrs somewhere but I am not sure where. Maybe https://github.com/NixOS/nixpkgs/pull/115246/files#diff-47bba45b2355a731c60917b1df71d696c8faf13cd40ca1415b4669470685d408R1472 can help you a bit?

My understanding of nix might be lacking here, so forgive me if I say something that doesn't make sense at all.

In this PR, no `packages` are being touched right? Those are modules, or functions that would help you build packages. Unless I'm wrong, nothing needs to be built on hydra. Just in the future, new packages will use this function to build, and those will need to be built on hydra.

Let me know if I'm making sense.
