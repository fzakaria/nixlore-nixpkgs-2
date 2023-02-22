From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.11] pipewire: fix pipewire-rs builds
Date: Wed, 22 Feb 2023 21:14:33 +0000
Message-ID: <217105.c1440805328@nixpkgs.nixlore.dev>
In-Reply-To: <217105@nixpkgs.nixlore.dev>
References: <217105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217105#issuecomment-1440805328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is so hacky. Maybe we should just backport the .66 update then? It seems to be OK on unstable...

That hasn't reached nixpkgs master yet (PR #216499) but I suppose it isn't bad, if you think so.  Including helvum bump (but that's not a mass rebuild so can be done any time).
