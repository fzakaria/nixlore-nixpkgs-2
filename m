From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sun, 14 Aug 2022 11:42:21 +0000
Message-ID: <186492.c1214349259@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214349259
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra has a hard time building its current set of packages as it is - see the process involved in merging a staging branch to master. And "all possible combinations" of options quickly balloons out of control: we have 5 boolean "enable" flags here, that's already 32 variants of this package (and therefore all its >500 reverse dependencies) it would make.
