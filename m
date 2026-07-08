From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iwd: add networks option
Date: Wed, 08 Jul 2026 15:06:01 +0000
Message-ID: <201625.c4916220541@nixpkgs.nixlore.dev>
In-Reply-To: <201625@nixpkgs.nixlore.dev>
References: <201625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201625#issuecomment-4916220541
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone working on this feature? It's a shame that there's support for declarative networks when using older `wpa_supplicant` and not the newer `iwd`. I see that someone has been working on this, but that person has closed their PR in 2020.

There's currently a way to declare Wi-Fi networks for iwd by manually writing files to `/var/lib/iwd`, but it's a hacky way.
