From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 0.0.13 -> 1.0.1
Date: Wed, 04 Nov 2020 06:57:59 +0000
Message-ID: <102678.c721549510@nixpkgs.nixlore.dev>
In-Reply-To: <102678@nixpkgs.nixlore.dev>
References: <102678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102678#issuecomment-721549510
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Ah, I had missed [the PR](https://github.com/NixOS/nixpkgs/pull/98316) was to staging (just saw that the Gnome 3.38 was merged and somehow assumed it was to master where this update was missing). Good to know I don't have to fix all the breakage on my own.

w.r.t. to the above PR, this bumps the version to current (one minor release) and fixes the checkPhase - shall I retarget this to staging or wait until it has landed in master? If so, should `librsvg` go to the propagatedBuildInputs?
