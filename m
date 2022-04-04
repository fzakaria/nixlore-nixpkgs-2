From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 00:04:56 +0000
Message-ID: <167016.r929737029@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#pullrequestreview-929737029
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really great stuff @FRidh! Thanks for taking a stab at this! It really is a brave endeavor.

I mostly have a bunch of questions:
* Where are the JSON manifests coming from? How do we retrieve these? It would be great if we could also have a script to generate them, or at minimum some documentation as to how to build these for new releases, etc.
* Is there a reason to not collect all of the disparate packages as they exist today into a new folder structure a la `python-modules`? In other words, derivations are spread out today: cudatoolkit is in one directory, cuDNN is in another, same for cuTENSOR, etc. Could we collect all of those things into a common `cuda-packages` directory?
* IIUC this abandons the old runfile way of building `cudatoolkit` in favor of the redist tarballs? If so, that's awesome!
* I haven't tested this out locally yet... What do you see as the major blockers to moving forward with this? 

Ok, I have a million questions but I'll stop here for now!
