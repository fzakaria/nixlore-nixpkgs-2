From: "osalbahr" <osalbahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: does not support macOS (Darwin)
Date: Wed, 05 Jul 2023 22:20:36 +0000
Message-ID: <241720.c1622607058@nixpkgs.nixlore.dev>
In-Reply-To: <241720@nixpkgs.nixlore.dev>
References: <241720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241720#issuecomment-1622607058
X-GitHub-Login: osalbahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It shows as compatible because the derivation states that it is.

Oh, ok. Thank you for clarifying. I’m new to nix so I don’t know how derivations work.

> 
> https://github.com/NixOS/nixpkgs/blob/098659cc0c9481747c5608918a9c5001d976b072/pkgs/applications/virtualization/distrobox/default.nix#L44
> 
> It would be a pretty easy fix to not show up as compatible with darwin targets. My question is since the expected behavior you mention is not what upstream currently supports, what it would take to close this issue? Would marking this package as not compatible until upstream supports darwin targets be enough? or something else?

Not sure what the proper action is tbh. I am reporting how I interpreted the page. I thought nix somehow made distrobox work on macOS but then it didn’t so I opened an issue. How is compatibility usually determined in nixpkgs?
