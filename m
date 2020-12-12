From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: 1.6.0 -> 1.7.0
Date: Sat, 12 Dec 2020 01:21:53 +0000
Message-ID: <106693.c743582930@nixpkgs.nixlore.dev>
In-Reply-To: <106693@nixpkgs.nixlore.dev>
References: <106693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106693#issuecomment-743582930
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's any such thing as plain `libusb` in `all-packages.nix`. There's `libusb1` or `libusb-compat-0_1`. This is causing the eval error.
