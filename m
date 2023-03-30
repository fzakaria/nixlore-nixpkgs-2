From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.38.2 -> 1.38.3
Date: Thu, 30 Mar 2023 11:02:37 +0000
Message-ID: <223841.c1490106131@nixpkgs.nixlore.dev>
In-Reply-To: <223841@nixpkgs.nixlore.dev>
References: <223841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223841#issuecomment-1490106131
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is needed mostly on Darwin, where shebangs cannot point to scripts

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md?plain=1#LL1079C11-L1079C11

Since it's just wrapping for Linux & there haven't been any issues so far I think leaving it is fine tbh.
