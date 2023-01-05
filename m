From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] emacs: build pgtk variant with full image support
Date: Thu, 05 Jan 2023 06:41:11 +0000
Message-ID: <207347.c1371839333@nixpkgs.nixlore.dev>
In-Reply-To: <207347@nixpkgs.nixlore.dev>
References: <207347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207347#issuecomment-1371839333
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should we backport this to stable? Anyone willing to use pgtk will be on an unstable branch of Emacs, so might as well use nixpkgs-unstable too.

Unless there is a specific need (bug fix, critical package etc.), we usually don't backport things.
