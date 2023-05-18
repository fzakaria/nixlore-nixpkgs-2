From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] outline: 0.68.1 -> 0.69.2
Date: Thu, 18 May 2023 13:43:17 +0000
Message-ID: <232235.c1553078101@nixpkgs.nixlore.dev>
In-Reply-To: <232235@nixpkgs.nixlore.dev>
References: <232235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232235#issuecomment-1553078101
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's a bit unfortunate the nixos test in `passthru.tests` is executed by ofborg, as outline is under a unfree license. Is there any way around this?
> 
> Actually building and redistributing it surely falls under a fair use by the license terms, but we don't really have distinction between «unfree as in nvidia drivers» and «unfree as don't sell it»
> 
> Should probably make a nice talking point for nixpkgs committee

While it would be nice, it would create a certain legal risk and we do not really want to have a DMCA on the nixpkgs repository someday. Except if you get some explicit exception, I don't think it's really feasible.

We have a `redistributable` flag IIRC.
