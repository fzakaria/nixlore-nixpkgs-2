From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Sat, 14 May 2022 09:30:19 +0000
Message-ID: <158076.c1126679524@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1126679524
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of interest was a solution to `-fuse-ld=lld` found? or was the plan to just patch it out?

I had a similar issue building deno because they moved aarch64-darwin to use that linker for speed, in the end I just patched it out

https://github.com/denoland/deno/blob/main/.cargo/config#L14
