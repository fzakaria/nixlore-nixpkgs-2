From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 113: libtiff-4.3.0: 2 advisories [6.5]
Date: Sat, 16 Apr 2022 19:15:28 +0000
Message-ID: <168673.c1100736700@nixpkgs.nixlore.dev>
In-Reply-To: <168673@nixpkgs.nixlore.dev>
References: <168673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168673#issuecomment-1100736700
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for CVE-2022-1056 is the same as the fix for CVE-2022-0891, which we've already applied.

CVE-2022-1210 hasn't been addressed by `libtiff` upstream and it looks like it may not be as they consider it `libjbig`'s fault
