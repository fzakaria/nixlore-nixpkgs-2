From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Wed, 25 Aug 2021 12:50:14 +0000
Message-ID: <135533.c905472804@nixpkgs.nixlore.dev>
In-Reply-To: <135533@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#issuecomment-905472804
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, you are right, I misread your diff. This indeed belongs in there, although I'd suggest the function should not take an attribute set, but instead two arguments: `withCFlags = flags: stdenv:` to be more consistent with the rest of the adapters.

The functions suggested in <https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694717057> OTOH belong somewhere else since they interact with packages, not `stdenv`s.
