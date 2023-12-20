From: "GitMensch" <GitMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cobol: refactor
Date: Wed, 20 Dec 2023 15:04:36 +0000
Message-ID: <182262.c1864629502@nixpkgs.nixlore.dev>
In-Reply-To: <182262@nixpkgs.nixlore.dev>
References: <182262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182262#issuecomment-1864629502
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault Can you please outline why you've added all those doc building and preconf dependencies?

Using the official tarball there all those doc and preconf files are already part of the download and just installing them leads to a reproducible result - while rebuilding them changes them depending on the version of the dependencies used. The only exception is the installed html version (which may be added to a tarball if you sent a patch upstream), but also for this you don't need all the preconf steps + dependencies and only part of the added dependencies.
