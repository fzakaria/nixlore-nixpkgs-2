From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 16:26:08 +0000
Message-ID: <255293.c1721545466@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721545466
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to know the mechanism by which vulkan knows to look there, but I think it should be sufficient to have the vulkan layer symlinked into `$out/share` the way that is done for `vkbasalt`.

At least, this is the case for me, with mangohud and vkbasalt, when using home-manager->user->packages.
