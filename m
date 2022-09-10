From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Sat, 10 Sep 2022 00:38:44 +0000
Message-ID: <106031.c1242576379@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-1242576379
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started picking this up in https://github.com/voidus/nixpkgs/tree/sd-image-f2fs
I got it built with f2fs as the file system but I still need to deal with the fact that U-boot doesn't speak f2fs, I don't think I've 100% understood what the issue here is.

I guess I'll create a new PR in the next few days to discuss these things.
