From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 03 Jan 2021 18:37:32 +0000
Message-ID: <92708.c753658839@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-753658839
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @L-as OK then how about this?
> 
>     * PR and fetch patch for `libjpeg-trubo`
> 
>     * Move the libtiff private headers to a separate `dev-internal` output so that programs inadvertently depending on them is avoided.

That sounds fine to me, I'll try that.
