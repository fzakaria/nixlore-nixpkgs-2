From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: make `poolSettings` properly overridable
Date: Fri, 23 Jul 2021 16:14:58 +0000
Message-ID: <131248.c885747869@nixpkgs.nixlore.dev>
In-Reply-To: <131248@nixpkgs.nixlore.dev>
References: <131248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131248#issuecomment-885747869
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens when I specify "pm" = "ondemand"; or "pm" = "static";?

`"pm" = "dynamic"` has `mkDefault` as priority, so this will override it.

> except I love how NixOS always has minimal working examples

I agree with that.

I have to admit that I don't remember exactly when we added this, but tbh I think that we can drop the entire option if we want an administrator to re-declare all of the options inside, because then I don't see much of a value in it.
