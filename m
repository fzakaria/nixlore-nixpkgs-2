From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Add a fix for CVE-2021-28831
Date: Mon, 03 May 2021 17:47:13 +0000
Message-ID: <121578.c831421605@nixpkgs.nixlore.dev>
In-Reply-To: <121578@nixpkgs.nixlore.dev>
References: <121578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121578#issuecomment-831421605
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Yes, though I do not feel too comfortable about it. 20.09 is still running 1.31.1, and the patch does not apply cleanly. I think I could backport the patch, but I would not be sure if I was missing context. Perhaps we could bump 20.09 to use 1.32.1 as well?
