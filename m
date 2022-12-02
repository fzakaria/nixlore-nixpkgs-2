From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris: 0.13.5 -> 0.14.0
Date: Fri, 02 Dec 2022 14:44:37 +0000
Message-ID: <203146.c1335340269@nixpkgs.nixlore.dev>
In-Reply-To: <203146@nixpkgs.nixlore.dev>
References: <203146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203146#issuecomment-1335340269
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm admittedly a bit confused as to if you've tested this or not. Your PR description says that you haven't since it might depend on the fixes branch, but is there a reason that you haven't tested that to see?

Either way, the fixes branch (#200470) has been merged, this should be okay to test properly now -- I'm only aware of one issue, and if you run into it, it'll be fixed sometime in the next day or two.

> It is also a bit difficult to properly test before buildNpmPackage reaches stable.

Similarly, what did you mean by this?
