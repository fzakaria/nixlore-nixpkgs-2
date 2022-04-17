From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rescursiveUpdateUntil` tries to merge non-set types
Date: Sun, 17 Apr 2022 16:17:17 +0000
Message-ID: <169044.c1100909208@nixpkgs.nixlore.dev>
In-Reply-To: <169044@nixpkgs.nixlore.dev>
References: <169044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169044#issuecomment-1100909208
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since recently there's also [the new `lib.updateManyAttrsByPath`](https://github.com/NixOS/nixpkgs/pull/147077) which imo is often a better alternative to many of these other set updating functions. For your motivating use case that might be a better option
