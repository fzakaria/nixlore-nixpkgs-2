From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Tue, 23 Feb 2021 23:39:58 +0000
Message-ID: <113716.c784609848@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-784609848
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where this claim comes from, but I actually confirmed that overriding config in `wpa_gui` and having it saved to `/etc/wpa_supplicant.conf` takes precedence. I mean I hoped this wouldn't be the case as this would've saved the time I invested in patching wpa_supplicant :D
