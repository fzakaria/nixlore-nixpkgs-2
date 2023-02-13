From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 19:20:26 +0000
Message-ID: <216142.c1428521065@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428521065
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfhook can't be built on mac. I missed one of the elf sections, here's an updated diff https://github.com/NixOS/nixpkgs/pull/216205/commits/efe92152fc2ea401a801ef4d54d8d5f3e805d5b0. AFAIK, all of the other patches should still be done on mac.
