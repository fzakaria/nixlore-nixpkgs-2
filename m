From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Sun, 08 Oct 2023 09:57:04 +0000
Message-ID: <257792.c1751981296@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1751981296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are still thousands (!) of regressed builds:

If someone could at least see what parts to revert to avoid most of the regressions, I think that would be helpful.  I dislike blocking for a long time, as it blocks security fixes among other things.  Identified risky changes could be moved out of the normal process, e.g. even get a separate Hydra jobset.

EDIT: I mean other than the darwin's nix/krb5 stuff.
