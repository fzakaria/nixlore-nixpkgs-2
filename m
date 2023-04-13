From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Thu, 13 Apr 2023 20:16:21 +0000
Message-ID: <213632.c1507560476@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1507560476
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I be aware of such changes in Texlive in Nix ? To be honest, I was quite surprised this morning when a colleague told me "It's not working" !

Good question, unstable is a moving target so I don't think there is an official channel announcing these changes. For stable releases, there are release notes, although I didn't propose one about TeX Live – maybe I should in this case.

At any rate, the `tlDeps` upgrade was meant to be backward compatible and invisible, so the breakage was a genuine new bug I introduced.
