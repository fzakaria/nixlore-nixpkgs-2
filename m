From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Sun, 24 Jul 2022 15:41:14 +0000
Message-ID: <177698.c1193343184@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1193343184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should enable this by default and disable it for the few packages that do not support it.
