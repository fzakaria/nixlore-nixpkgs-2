From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: replace createFindlibDestdir with equivalent preInstall hook
Date: Sat, 29 May 2021 11:03:03 +0000
Message-ID: <124504.c850814442@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504#issuecomment-850814442
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build `nixos-install-tools` on my branch, so that failure is likely unrelated (can't get the log).

Rebuild count looks fine for `master` and OCaml packages build quite fast as well.

I'd ask that we don't squash and merge this PR — the changes are somewhat orthogonal and I've taken care that they are ordered in a way that there shouldn't be intermediate broken commits.
