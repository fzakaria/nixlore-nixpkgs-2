From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Wed, 19 Aug 2020 02:45:59 +0000
Message-ID: <94862.c675819196@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-675819196
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to correct the type from `either (bool str (listOf str))` to `oneOf [ boot str (listOf str) ]`, but I also did a refactoring using freeform modules as introduced in #82743, which really brings this module to the next level, see https://github.com/Infinisil/nixpkgs/commit/f3f2130cd9d555d8c09859db1f07506f81d54eb3
