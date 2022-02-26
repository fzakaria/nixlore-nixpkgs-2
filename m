From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sat, 26 Feb 2022 13:02:15 +0000
Message-ID: <161003.c1052119136@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1052119136
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also share this concern. I think the `MimeType` work that you have proposed above will preclude us being able to use the `plist` nix generator; I don't like the idea of generating a plist with bash either. The only other thing I can think of is calling nix to generate the plist as part of the build. i.e. invoking nix at build time for a package to generate the plist, but this feels like a huge hack.

If it came to that, I’d be more inclined to rewrite it in Rust and call that from the shell-hook than try to get fancy with calling nix from nix. I hope not though. It’d be better if it were possible to continue building on the same base.
