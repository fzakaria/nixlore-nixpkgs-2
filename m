From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: avoid hard links
Date: Fri, 26 Feb 2021 01:14:10 +0000
Message-ID: <114371.c786339988@nixpkgs.nixlore.dev>
In-Reply-To: <114371@nixpkgs.nixlore.dev>
References: <114371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114371#issuecomment-786339988
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But... nix optimizer will convert identical files to hardlinks to each other anyway.

So there is non-determinism on how long ago Nix Store was optimized.
That should be fixed in `squashfs` somehow
