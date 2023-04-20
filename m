From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Thu, 20 Apr 2023 19:34:20 +0000
Message-ID: <224806.c1516846383@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#issuecomment-1516846383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before https://github.com/NixOS/nixpkgs/pull/210843 `buildRustCrate` was unconditionally stripping all builds, including `debug` builds.  That was fixed by https://github.com/NixOS/nixpkgs/pull/210843.  Maybe you're doing a debug build?  If so, either switch to doing a release build or else strip manually.

> I've tested on some internal crate.

Please post a complete reproducer in #210843 if it was the cause; if not, please open a new issue and reference it here.  Because github is still stuck in the 1970s, before the world discovered threaded discussions.
