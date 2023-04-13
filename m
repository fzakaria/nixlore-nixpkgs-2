From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Thu, 13 Apr 2023 20:06:54 +0000
Message-ID: <213632.c1507548222@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1507548222
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I didn't like so much is that we now MUST add the `version` attributes.

Thanks for the report! I am writing a tiny PR as we speak. The `version` attribute is not essential and we can make Nixpkgs accept packages without them.

If you spot something else that's weird, please let me know. Apart from the `pkgs = [ finalAttrs.finalPackage ];` thing, it's cumbersome and I want to get rid of it, but it's another big change, so probably something for the 23.11 release.
