From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches.fix-em-ice-bonding: remove
Date: Thu, 25 May 2023 20:20:54 +0000
Message-ID: <233846.r1444594329@nixpkgs.nixlore.dev>
In-Reply-To: <233846@nixpkgs.nixlore.dev>
References: <233846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233846#pullrequestreview-1444594329
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested on the affected hardware (an `n3.xlarge.x86`) with kernels 5.15 and 6.1 (6.0 was also affected at the time, but has since been dropped from Nixpkgs, so yeah). It appears to be working fine without this, so I'd say we're good to go!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
