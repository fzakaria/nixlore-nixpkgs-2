From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 12:49:52 +0000
Message-ID: <167016.c1086862142@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1086862142
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [163704#1086739688](https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1086739688) I tried to start with a description of a hypothetical public interface that I feel wouldn't block any of our purposes.

IIUC, the scope of the PR at hand is specifically to split cudatoolkit into smaller packages.
This necessarily affects the interface too, so maybe it would be easier to discuss the draft in detail, if you gave an introduction in terms of what API we're going to have when this is merged, and where would we push the interface next?

In particular, how do you see (now and in the following PRs) the downstream derivations should consume cuda-related pieces; how does a maintainer handle a derivation in a package set that suddenly requires a custom combination of cuda packages; how does the end-user achieve the same in an overlay?
