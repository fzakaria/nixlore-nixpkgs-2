From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 12 May 2021 20:34:25 +0000
Message-ID: <111487.c840078869@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-840078869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#122399 seems to be the most critical.

#120790 could help some things, but I didn't encounter an edge case that was fixed by those cleanups at the time, so may not be urgent to fast track (at least for native compilation). There were some eval issues surrounding it, so may not be possible to merge on its own (see comment at the end of the PR).

For #122655, I'd first see how it does in staging.
