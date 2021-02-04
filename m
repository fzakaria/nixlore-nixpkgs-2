From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:33:30 +0000
Message-ID: <111888.c773205939@nixpkgs.nixlore.dev>
In-Reply-To: <111888@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#issuecomment-773205939
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann also, unrelated to this PR, is there a benefit to doing the `/usr/local` substitute in `postPatch` over `prePatch`

I want to cleanup dwm a bit and was wondering if it was worth moving it to `postPatch` or maybe moving this one to `prePatch`

I guess in the case of dwm it makes it easy to have `prePatch` always be there and have the additional conf stuff in `postPatch`

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/window-managers/dwm/default.nix
