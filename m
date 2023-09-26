From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Remove duplicate meson flag for sysusers
Date: Tue, 26 Sep 2023 15:16:59 +0000
Message-ID: <257398.c1735759734@nixpkgs.nixlore.dev>
In-Reply-To: <257398@nixpkgs.nixlore.dev>
References: <257398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257398#issuecomment-1735759734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Out of curiosity, are you using `systemd-sysusers` somewhere?

So far, NixOS is not, which is why there's nothing setting it to true in the derivation we build, but that could change, once there's some module-system tooling and a VM test.
