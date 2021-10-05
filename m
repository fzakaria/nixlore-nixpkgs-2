From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: remove vendoring using builtin capabilities
Date: Tue, 05 Oct 2021 20:24:23 +0000
Message-ID: <140612.c934775300@nixpkgs.nixlore.dev>
In-Reply-To: <140612@nixpkgs.nixlore.dev>
References: <140612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140612#issuecomment-934775300
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean this wouldn't really change the optimization flags used, just compile everything as a single compilation unit which allows cross file optimizations, a low tech `-flto`, if you will.
