From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Mon, 28 Dec 2020 16:47:40 +0000
Message-ID: <107556.c751782661@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751782661
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also thought that 1. and 2. were infeasible but when the hash had changed for the third time within a few weeks I decided to just try and ask whether the maintainer would accept a patch to build without git.  The case I made in this situation was “building from the release tarball I downloaded via GitHub fails”.  That's probably better than saying “my exotic package manager can't deal with non-determinisitic `.git` directories” which might fall on deaf ears.
