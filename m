From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: only use cryptsetup units if systemd was built with it
Date: Sat, 29 Jan 2022 18:49:30 +0000
Message-ID: <157053.c1024966238@nixpkgs.nixlore.dev>
In-Reply-To: <157053@nixpkgs.nixlore.dev>
References: <157053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157053#issuecomment-1024966238
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It might trigger a mass rebuild

passthru is exactly there for not affecting the drv, so it shouldn't. At that point though, shouldn't we be passing through all of the `with*` flags? And now I'm wondering why there isn't a way to access package args --- they're certainly kept around in order to provide `override`.
