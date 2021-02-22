From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Feb 2021 18:06:40 +0000
Message-ID: <113716.c783563696@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-783563696
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also `networking.supplicant` option. Is it possible to declare declarative networks in `extraConf` and set `configFile.path` to include temporary networks? This requires `networking.wireless` to be disabled, I presume.
