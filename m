From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix_2_4: 2.4pre-rc1 -> 2.4
Date: Mon, 08 Nov 2021 02:10:27 +0000
Message-ID: <144831.c962750550@nixpkgs.nixlore.dev>
In-Reply-To: <144831@nixpkgs.nixlore.dev>
References: <144831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144831#issuecomment-962750550
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lovesegfault Maybe we could have a PR with just the nix 2.4 bump and no introduction of `nix_2_3`. This would probably be faster to merge, and leave the #144197 introducing both `nix = nix_2_4` and the introduction of `nix_2_3`.
> 
> WDYT?

I'm going to keep the introduction of `nix_2_3` in this one, but remove all of the commits pinning pkgs to it.

So all this will do is:
1. Update `nix_2_4` with some fixes for static
2. Create `nix_2_3`
