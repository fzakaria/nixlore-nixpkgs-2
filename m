From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 10:15:39 +0000
Message-ID: <226145.r1403683064@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#pullrequestreview-1403683064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please break this up into a minimum of three separate PRs: `lib/systems`, `cc-wrapper`, and everything else.

The `lib/systems` part needs some changes (see below) but is basically feasible.  I have very serious concerns about the `cc-wrapper` approach.
