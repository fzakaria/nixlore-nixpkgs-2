From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Sun, 26 Nov 2023 19:59:33 +0000
Message-ID: <105561.c1826882259@nixpkgs.nixlore.dev>
In-Reply-To: <105561@nixpkgs.nixlore.dev>
References: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561#issuecomment-1826882259
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should we not use something different in the minimal iso?
`iwd` is quite a better fit for a *minimal* image compared to networkmanager, I think.
I guess consistency between images could be worth something, just not that much in my opinion.
