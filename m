From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/gnupg-ccid: init udev rules
Date: Wed, 28 Apr 2021 21:24:28 +0000
Message-ID: <121085.c828789895@nixpkgs.nixlore.dev>
In-Reply-To: <121085@nixpkgs.nixlore.dev>
References: <121085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121085#issuecomment-828789895
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nice, to make things more confusing, the gnupg pointed me at debians' rules, which are much more expansive, and go-figure, include yubikey's identifiers too...

... so... maybe I'll update these rules to include the full debian list. And I guess users who activate this AND manually link the yk package in `serivces.udev.packages` will be doubly-covered.
