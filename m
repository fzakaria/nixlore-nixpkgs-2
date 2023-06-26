From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: add missing head tag to html output
Date: Mon, 26 Jun 2023 20:26:59 +0000
Message-ID: <239986.r1499369629@nixpkgs.nixlore.dev>
In-Reply-To: <239986@nixpkgs.nixlore.dev>
References: <239986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239986#pullrequestreview-1499369629
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing this (and sorry I didn't get around to sending a single-line PR for it)! I will say: it affects browsers quite severely (entire page will not render) when they actually interpret the page as XHTML (served with correct MIME type or, locally, with `.xhtml` extension). But nobody seems to actually do this, so the page is not interpreted as XHTML at all, which has [its own problems](https://hixie.ch/advocacy/xhtml) and is what allowed this to regress without anyone else noticing :(

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
