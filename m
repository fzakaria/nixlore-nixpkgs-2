From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: fix sandboxed builds
Date: Fri, 23 Apr 2021 20:09:21 +0000
Message-ID: <120310.c825892742@nixpkgs.nixlore.dev>
In-Reply-To: <120310@nixpkgs.nixlore.dev>
References: <120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120310#issuecomment-825892742
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will I need to wait for this to be merged before using it here?

No need for that. Please use `fetchpatch` instead of keeping the patch in the tree.
