From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Mon, 31 May 2021 08:20:31 +0000
Message-ID: <124976.c851307037@nixpkgs.nixlore.dev>
In-Reply-To: <124976@nixpkgs.nixlore.dev>
References: <124976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124976#issuecomment-851307037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer: this got me confused for a long time.

The "staging-21.05" jobset on Hydra was following "staging-next-21.05" branch and I couldn't find out why it wasn't picking up the change, because I wouldn't suspect existence of the -next branch for releases (the original motivation for splitting "staging-next"+"staging" doesn't apply there).

Anyway, I ended up with the jobset pointed to "staging-21.05", so that Hydra is working on binaries.  That shouldn't restrict your choice on what to put into the release (planned for today already but much later, I expect).
