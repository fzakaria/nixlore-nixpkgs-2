From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Fri, 03 Nov 2023 20:37:12 +0000
Message-ID: <251795.c1793064894@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1793064894
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think vinegarhq/vinegar#252 affects NixOS? The copy of 1.5.4 I had installed stopped working, and a freshly-built 1.5.7 was unable to start due to a missing `slices` package, but I changed the pinned Nixpkgs to one from yesterday and (after recompiling WINE ofc -_-) now it does.

edit: @ the person above me: Why are you running userspace programs with sudo on NixOS? You're asking for broken file permissions.
