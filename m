From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pylint: 2.13.5 -> 2.13.8
Date: Fri, 06 May 2022 15:50:52 +0000
Message-ID: <171523.c1119760658@nixpkgs.nixlore.dev>
In-Reply-To: <171523@nixpkgs.nixlore.dev>
References: <171523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171523#issuecomment-1119760658
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm reluctant to accept another update to pylint/astroid before the branch off, since they can be quite problematic.

@mweinelt Would adding the top-level package and the longDescription alone be less problematic?
Searching for the packaged tools (pyreverse, epylint and symilar) and finding them on https://search.nixos.org/packages?channel=unstable would be made possible, if they were mentioned in the package's description.
I had troubles finding them initially and wanted to contribute to a solution
