From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Sat, 09 Sep 2023 22:39:16 +0000
Message-ID: <233265.c1712655123@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1712655123
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode how can I apply your patch to my nix home-manager? I'm not too familiar with the internal workings on home-manager, but it seems i cant start nix home manager due to [this issue](https://www.reddit.com/r/NixOS/comments/16ea980/nix_home_manager_breaking_due_to_mesa_2315/)
>  https://github.com/wn/nixfiles

I replied in the reddit thread, but I’ll also reply here. I applied the patch and copied the resulting derivation into an overlay.

https://gist.github.com/reckenrode/dc4fb6bbcec0384a9dd3917e5af24e7f
