From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: build with jemalloc"
Date: Thu, 22 Sep 2022 11:11:14 +0000
Message-ID: <192328.c1254875527@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328#issuecomment-1254875527
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the moment I think merging this PR is probably the least bad option, for the next staging cycle we can try switching to the newer sdk or finding a jemalloc fix.

Agreed -- let's buy us some time, even if this may be a ticking time bomb (maybe we should reopen #144704 so people are aware that this probably will be occurring on unstable?)
