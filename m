From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Sun, 25 Apr 2021 04:21:50 +0000
Message-ID: <120555.c826251197@nixpkgs.nixlore.dev>
In-Reply-To: <120555@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#issuecomment-826251197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the motivation is that it would upload too much rebuild manual data to cachix?
Would it be more acceptable if we only cache the tools that are needed to build the manual rather than the manual itself?
This would be helpful for staging branches.
