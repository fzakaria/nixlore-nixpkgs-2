From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 17:42:12 +0000
Message-ID: <141451.c943578553@nixpkgs.nixlore.dev>
In-Reply-To: <141451@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#issuecomment-943578553
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great work on the doubles, thanks! I'm still hoping we can get some clarity on the flakes thing — setting it to the tier3 platforms only happened recently, and I'd like to understand why that was done (which required that list to be created in the first place) instead of the much simpler solution of platforms.all.

Ah, I didn't notice that was a recent change. @zimbatm is there a reason why the flake doesn't export every platform?
