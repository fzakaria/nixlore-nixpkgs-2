From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass: switch to go_1_18_3
Date: Mon, 25 Jul 2022 06:14:48 +0000
Message-ID: <182327.c1193625491@nixpkgs.nixlore.dev>
In-Reply-To: <182327@nixpkgs.nixlore.dev>
References: <182327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182327#issuecomment-1193625491
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure when go_1_18_15 will get released

Couple of weeks. Could also backport the fix so it would be fixed in the next staging cycle.

> I'd rather see your non-obstrusive workaround shown in https://github.com/NixOS/nixpkgs/pull/182327#issuecomment-1191356536 shipped than keeping the build in nixpkgs master broken.

If waiting for the next staging cycle isn't acceptable I'd like to see that some other attempt at fixing this before we resort  to adding another top-level `buildGoModule` (and building another `go`) for what is basically just variants of one broken package.
