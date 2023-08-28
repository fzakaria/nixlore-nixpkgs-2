From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortify-headers: 1.1alpine1 -> 1.1alpine3
Date: Mon, 28 Aug 2023 13:26:15 +0000
Message-ID: <251768.c1695699091@nixpkgs.nixlore.dev>
In-Reply-To: <251768@nixpkgs.nixlore.dev>
References: <251768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251768#issuecomment-1695699091
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

define "musl users". I have a device that's running full nixos with musl, but that can't be upgraded to current master because of too many build failures being introduced in the last two staging cycles, some of which would be fixed by this.
On the other hand people who do one-off musl package builds probably don't care either.
Generally, I think we care about hydra rebuilds.
