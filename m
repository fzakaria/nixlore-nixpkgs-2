From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack doesn't build anymore (again)
Date: Sat, 02 Jan 2021 03:11:06 +0000
Message-ID: <107580.c753423351@nixpkgs.nixlore.dev>
In-Reply-To: <107580@nixpkgs.nixlore.dev>
References: <107580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107580#issuecomment-753423351
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrote my comment after a little more investigation: Take a look at this commit on the VCV Rack v1 development branch: https://github.com/VCVRack/Rack/commit/2db08f15a00f6792bb3a45db31dd13f94966beed

It looks like the problem isn't an edge case with the way the nixpkgs BitBucket fetcher works—the pffft Mercurial repo simply got deleted from BitBucket, so now the latest development version of VCV Rack pulls a zip file of it from the VCV Rack web site instead.
