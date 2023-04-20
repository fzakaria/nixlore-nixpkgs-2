From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.67.1 -> 1.68.1
Date: Thu, 20 Apr 2023 19:42:32 +0000
Message-ID: <220373.c1516856132@nixpkgs.nixlore.dev>
In-Reply-To: <220373@nixpkgs.nixlore.dev>
References: <220373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220373#issuecomment-1516856132
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lblasc, unless you are 100% sure that it was this PR that caused your problem, you need to open a new issue for your problem (you can reference it here).  Otherwise the discussion keeps getting moved from one PR to another, pinging the wrong people.

> I've tested on some internal crate.

Please post a complete reproducer in the new issue when you open it.

Note: before https://github.com/NixOS/nixpkgs/pull/210843 `buildRustCrate` was unconditionally stripping all builds, including `debug` builds.  That was fixed by https://github.com/NixOS/nixpkgs/pull/210843.  Maybe you're doing a debug build?  If so, either switch to doing a release build or else strip manually.
