From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: remove references to unnecessary store paths
Date: Wed, 25 Jan 2023 08:24:38 +0000
Message-ID: <206439.c1403248710@nixpkgs.nixlore.dev>
In-Reply-To: <206439@nixpkgs.nixlore.dev>
References: <206439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206439#issuecomment-1403248710
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at that PR @SuperSandro2000!
No, sadly there is no way to remove that reference, it seems like OCaml compiler just inlines its full path to the binary it produces.
