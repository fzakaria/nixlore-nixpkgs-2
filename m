From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 16 Aug 2020 14:09:06 +0000
Message-ID: <92708.c674531059@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-674531059
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - I'm satisfied that the included tiff patch fixes both CVE-2019-12211 and CVE-2019-12213.
 - I'm satisfied that unbundling `openjpeg` resolves CVE-2019-12214
 - I'm satisfied that unbundling `jxrlib` resolves CVE-2019-12212

For the tiff patch, naming it `CVE-2019-12211.CVE-2019-12213.patch` should allow scanners to pick it up.

_Maybe_ shoehorning CVE-2019-12212 and CVE-2019-12214 into the name for the unbundling patch is worth it to get those struck off too.

I don't think we build the docs, so tbh I don't think we should bother with the doxygen patch.

If you do a rebase I'll do a proper review :)
