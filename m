From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Create state directory with correct owner.
Date: Wed, 09 Sep 2020 22:29:35 +0000
Message-ID: <97592.c689856129@nixpkgs.nixlore.dev>
In-Reply-To: <97592@nixpkgs.nixlore.dev>
References: <97592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97592#issuecomment-689856129
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. What's weird is that I'm running chrony on two systems (on 20.03) and I don't see this issue. Both instances have `/var/lib/chrony/chrony.drift` files which changed yesterday, so they're definitely being written to. The folders belong to chrony on both systems. Since it's dropping privileges (`-u chrony`) this really shouldn't be a problem.
