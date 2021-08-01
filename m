From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 08:44:25 +0000
Message-ID: <132286.c890477930@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890477930
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to understand why the modification happens.

I tried just dumb bisection.  The problem seems reliably reproducible on my machine, and I arrived at c5114b3d3ef. (retried multiple times on the commit and its parent)  But it doesn't really make sense, and reverting that merge on master does _not_ fix it for me anyway.
