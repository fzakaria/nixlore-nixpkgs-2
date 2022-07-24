From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 13:59:44 +0000
Message-ID: <181963.c1193324114@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193324114
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aiotter Thanks for the log of `make check`! I have fixed some of the problems found in the log (https://github.com/akinomyoga/ble.sh/commit/fa955c1ac21dab48ea8104819dea0d5d35434a28).

But some of the problems found in building the derivation is not yet solved. They seem to be related to the available locales in the building environment of nix. In particular, A UTF-8 locale needs to be set for `make check`, but even `en_US.utf8` doesn't seem to be available in the building environment as far as I see the log. Could you tell which locales are available in the building environment of nix, or can you add UTF-8 locales as build-time dependencies?
