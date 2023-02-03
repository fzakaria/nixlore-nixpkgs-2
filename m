From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Fri, 03 Feb 2023 18:45:53 +0000
Message-ID: <214021.c1416262021@nixpkgs.nixlore.dev>
In-Reply-To: <214021@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#issuecomment-1416262021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Aligns with `imap0`. And why is that not `imap` itself? Because traditionally `imap` existed, but it started indexing from 1, which was counterintuitive, so `imap` was deprecated and `imap0` and `imap1` were introduced instead to make it obvious. While we could ignore that legacy and just go with `ifilter` indexed from 0 (which is the obvious choice for Nix), I figured it wouldn't be a problem to be more explicit about it.
