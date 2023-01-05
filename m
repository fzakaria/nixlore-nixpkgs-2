From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] emacs: build pgtk variant with full image support
Date: Thu, 05 Jan 2023 10:32:12 +0000
Message-ID: <207347.c1372042659@nixpkgs.nixlore.dev>
In-Reply-To: <207347@nixpkgs.nixlore.dev>
References: <207347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207347#issuecomment-1372042659
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there is a specific need (bug fix, critical package etc.), we usually don't backport things.

"Images don't render" sounds like a bug, so this PR would be a bug fix.

> Why should we backport this to stable? Anyone willing to use pgtk will be on an unstable branch of Emacs, so might as well use nixpkgs-unstable too.

I run stable and the emacs overlay (because I wanted pgtk), and I ran into this.  I assume whoever initiated the backport had a similar experience.  I don't really want to use nixkpkgs-unstable because that would probably include unstable libraries like glibc or gtk.
