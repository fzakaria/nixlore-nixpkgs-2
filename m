From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Sun, 18 Jun 2023 21:38:25 +0000
Message-ID: <132352.c1596276098@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1596276098
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. It happened again (on latest unstable) with specific game on `wineWowPackages.unstableFull` package; however the very same game was working fine on wine 8.5, somewhere within a week timeframe before [this update](https://github.com/NixOS/nixpkgs/pull/237206). I do not claim that the update caused a regression, most likely issue is about changes in dependencies.
Just to clarify:
working version - [0eeebd64de89e4163f4d3cf34ffe925a5cf67a05](https://github.com/NixOS/nixpkgs/tree/0eeebd64de89e4163f4d3cf34ffe925a5cf67a05)
broken version - [04af42f3b31dba0ef742d254456dc4c14eedac86](https://github.com/NixOS/nixpkgs/tree/04af42f3b31dba0ef742d254456dc4c14eedac86)
