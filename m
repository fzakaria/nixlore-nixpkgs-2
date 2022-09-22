From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 22 Sep 2022 04:16:17 +0000
Message-ID: <108063.c1254503973@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-1254503973
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof I rebased this and added all the new sections to the table of contents.

## section numbering

I am not excited about adding this feature. On top of the concern you brought up of them being unstable, it requires the table of contents to be more structured, which is something I don't like. I'd rather it be more curated by people. One example of this issue is the automated table of contents in the current manual does not put Haskell at the top level, and this frustrated them enough to move their documentation out of the manual to a separate site.

## styling

There are various bugs with the styles in mmdoc. At my current CSS skill level, I probably need to invest a few weeks of my time to fix it, so it might be a long time before that happens. If someone more skilled at CSS who is also interested in writing very minimal CSS would like to help out, I'd be excited to show them what's going on!

## path forward?

Maybe a good path forward would be to try to modify this MR in such a way that it can be merged into nixpkgs without forcing the manual to switch over in a more real way. Like maybe we can merge in the .md auto generated docs first, then this can probably go in without being too disruptive on the current manual
