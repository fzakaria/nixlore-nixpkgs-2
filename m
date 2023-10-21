From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 21 Oct 2023 17:51:28 +0000
Message-ID: <101454.c1773877102@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-1773877102
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think Tow-Boot should have any impact on U-Boot packaging in nixpkgs. Was this discussed somewhere?

Binary blobs are never nice, but we already support the ODROID-C2, and the C4 is basically the same. This PR also gets rid of some of the existing C2 blobs.

My only suggestion after reading through this PR again is that perhaps the package attributes should be `firmware-odroid-c2/c4`. Our U-Boot packages use camel case, and I'm guilty of copying it with `armTrustedFirmware`, but this is not the standard convention in nixpkgs.
