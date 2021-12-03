From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Fri, 03 Dec 2021 22:30:42 +0000
Message-ID: <147547.c985886049@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-985886049
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even making the FOD hash conditional on platform isn't sufficient because most modern x86_64-darwin systems use APFS, which behaves like typical Linux filesystems w.r.t. unicode normalization.

I feel like the simplest solution may be to switch the hydra builders over to APFS
