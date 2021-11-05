From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Fri, 05 Nov 2021 16:02:42 +0000
Message-ID: <140046.c962017909@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-962017909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just merged https://github.com/NixOS/nixpkgs/pull/144422 into staging.

Could this be rebased on top of (and target) staging as well? I'd like to avoid this making `bootctl install` work again, and potentially breaking machines affected by https://github.com/NixOS/nixpkgs/issues/143847 until the fix from staging ends up in master.
