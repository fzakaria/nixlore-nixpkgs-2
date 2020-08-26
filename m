From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: convert patch series files to Nix expressions
Date: Wed, 26 Aug 2020 14:27:37 +0000
Message-ID: <96269.c680914589@nixpkgs.nixlore.dev>
In-Reply-To: <96269@nixpkgs.nixlore.dev>
References: <96269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96269#issuecomment-680914589
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It exists to read patch series files in the [Quilt](https://git.savannah.nongnu.org/cgit/quilt.git/plain/doc/quilt.pdf) format, something made completely
> redundant by the Nix expression language having full support for lists and comments.

Quilt is in no way made redundant by the Nix expression language. Nix does not provide a workflow for managing patches: applying patches to an unpacked source tree, editing, and reordering patches. By all means, let's remove the patch series files, but let's not justify it with false statements.

By the way, as a maintainer, the only thing that was a bigger pain for me than dealing with Quilt, was dealing with lots of patches _without_ Quilt, so if anyone has suggestions there, I'm listening.
