From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flakes: add a module list and the script to create it
Date: Fri, 03 Sep 2021 00:11:13 +0000
Message-ID: <136517.c912146097@nixpkgs.nixlore.dev>
In-Reply-To: <136517@nixpkgs.nixlore.dev>
References: <136517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136517#issuecomment-912146097
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the infinite recusion has much more to do with the way `inputs` is (maybe not) being propagated through to the nixos configuration.

This is the same behavior I'd expect to see if someone added `inputs` to their module function args without actually configuring things properly so that `inputs` is actually passed in (for example, I don't see this in the config you posted...)
