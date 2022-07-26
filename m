From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 26 Jul 2022 11:15:46 +0000
Message-ID: <182953.c1195349357@nixpkgs.nixlore.dev>
In-Reply-To: <182953@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#issuecomment-1195349357
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, OfBorg doesn't show removed packages, but if you run the rebuild-amount script in reverse, you can see which packages get thrown by this.  It's more than I expected, hundreds just from `home-assistant`.

I believe this needs community feedback, around disallowing this, using `src.override`, etc.
