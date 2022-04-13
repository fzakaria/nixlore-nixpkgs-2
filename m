From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: slim down UEFI El Torito image
Date: Wed, 13 Apr 2022 23:27:09 +0000
Message-ID: <165876.c1098571513@nixpkgs.nixlore.dev>
In-Reply-To: <165876@nixpkgs.nixlore.dev>
References: <165876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165876#issuecomment-1098571513
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I thought I commented on that. The kernel and initrd have been in the El Torito image since EFI support was introduced back in 2012: https://github.com/NixOS/nixpkgs/blob/097c656361f597f36be798b8b2d50c34446dea5a/modules/installer/cd-dvd/iso-image.nix#L131-L134

I don't think it was absolutely necessary then either.
