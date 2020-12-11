From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC in pkgsCross.armhf-embedded does not build
Date: Fri, 11 Dec 2020 20:33:56 +0000
Message-ID: <96921.c743413058@nixpkgs.nixlore.dev>
In-Reply-To: <96921@nixpkgs.nixlore.dev>
References: <96921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96921#issuecomment-743413058
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build qmk_firmare, but it fails just like @malte-v points out. Is there any way to circumvent the error until there is a proper solution? I'm thinking it could be possible to override qmk_firmware to use an older, non-breaking, version of gcc, but I'm not sure how I could go about doing that (if it would even work).
