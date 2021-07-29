From: "EggBaconAndSpam" <EggBaconAndSpam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: apply patch for CVE-2020-35492
Date: Thu, 29 Jul 2021 19:18:55 +0000
Message-ID: <131949.c889395922@nixpkgs.nixlore.dev>
In-Reply-To: <131949@nixpkgs.nixlore.dev>
References: <131949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131949#issuecomment-889395922
X-GitHub-Login: EggBaconAndSpam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 can you clarify what you mean? The patch touches these files:
```
 src/cairo-image-compositor.c                |   8 ++--
 test/Makefile.sources                       |   1 +
 test/bug-image-compositor.c                 |  39 ++++++++++++++++++++
 test/reference/bug-image-compositor.ref.png | Bin 0 -> 185 bytes
```
Of those, only the changes to `src/cairo-image-compositor.c` are of real interest to us.
