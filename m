From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: create xkb option by default
Date: Sun, 15 Oct 2023 20:35:06 +0000
Message-ID: <260779.c1763497556@nixpkgs.nixlore.dev>
In-Reply-To: <260779@nixpkgs.nixlore.dev>
References: <260779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260779#issuecomment-1763497556
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there any use to this being a submodule? The options could have just been prefixed with `xkb`. I mean, like in [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pdns-recursor.nix?rgh-link-date=2023-10-13T06%3A56%3A38Z#L32).
> 
> No reason, I think we both just forgot that was possible.

Not so much forgot as never knew that was a possibility. Maybe the docs should be updated to reflect that this should be the default way to group options when there are no options at the top level?

Thank you both for helping and clarifying!
