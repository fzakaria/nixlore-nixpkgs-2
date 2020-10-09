From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: build with zstd support
Date: Fri, 09 Oct 2020 19:09:47 +0000
Message-ID: <100096.c706356121@nixpkgs.nixlore.dev>
In-Reply-To: <100096@nixpkgs.nixlore.dev>
References: <100096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100096#issuecomment-706356121
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner this is what happens when I try to do so:
`heaptrack was built without zstd support, cannot decompressed data file: ./heaptrack.program.8773.zst`

![image](https://user-images.githubusercontent.com/1847524/95622268-1ff16d80-0a41-11eb-8cf8-06048b3622cc.png)
Ironically, the hint/watermark text suggests `zst` (I guess the flag checking isn't _that_ complex in the main application)
