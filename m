From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Thu, 07 Jan 2021 22:47:35 +0000
Message-ID: <97883.c756433760@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-756433760
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard trying with `total_mem`, @makefu on IRC reported (coincidentally) the same issue on a 4GB variant.

I suspect something other than the memory amount.

Though, a new thought (I shared with @makefu on IRC) is that it could be related to the firmware installed to the eeprom. I don't know which version I have, but I did confirm that it boots on my setup. I know that an arbitrary date in the past I updated the eeprom, so I only know that it's not the one it shipped with, and not the latest.
