From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 20 Feb 2021 07:52:58 +0000
Message-ID: <105026.c782581834@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-782581834
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #113751 (`libglvnd`) + #113752 (`libgcrypt`) + #113754 (`mesa`) to fix things outside of this PR, merge and allow a rebase to see a big bump in the number of things that build.

The following commits should be incorporated in this PR, as they don't make much sense otherwise, and they are pretty basic in what they address:

* https://github.com/bobrik/nixpkgs/commit/4dbbad8424aafacc9ee770c708e2d7a215beb889
* https://github.com/bobrik/nixpkgs/commit/bd5ac5731c80d349fc776372c0720ad57341bbc3
* https://github.com/bobrik/nixpkgs/commit/52a149d470a4643dbc6b5ff3de26bc70fe628044

https://github.com/bobrik/nixpkgs/commit/91c08a8576e128d87e26683a84f22e15ef399974 still makes sense to me, but maybe there's something I'm missing.
