From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: retroarchFull (various packages, unstable,23.05)
Date: Sun, 19 Nov 2023 22:57:06 +0000
Message-ID: <259488.c1818005338@nixpkgs.nixlore.dev>
In-Reply-To: <259488@nixpkgs.nixlore.dev>
References: <259488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259488#issuecomment-1818005338
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. Just noticing that in presence of such GitHub HTTPS URL content weirdness, using `fetchgit` like this (https://github.com/zeuner/nixpkgs/commit/b4da7790568bb8b3847367fe1a9133cbc794e7f5) allowed me to retrieve the source code of some cores in a way so it matched the hashes in `hashes.json`. Which makes kind of sense considering that git was designed to have an immutable and hash-protected history, while HTTPS URLs on some web server provide no such guarantee.

Of course, if there is a better way to solve this, I'm also happy.
