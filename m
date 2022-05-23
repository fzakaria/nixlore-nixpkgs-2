From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Mon, 23 May 2022 18:57:22 +0000
Message-ID: <174093.c1135030091@nixpkgs.nixlore.dev>
In-Reply-To: <174093@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#issuecomment-1135030091
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should reuse NixOS modules instead of `buildEnv`/`symlinkJoin` or other not-quite-fitting solutions. I wish I could spend time on that. It's just a couple of small refactoring PRs away.
