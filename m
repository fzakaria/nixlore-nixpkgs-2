From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Mon, 10 Aug 2020 20:56:22 +0000
Message-ID: <94799.c671585397@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-671585397
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another confusion point is that enabling xserver is required for any of the desktop environments to work. From a Nix/module perspective, this is fine and makes perfectly sense. But from an intuition stand point, I'd think enabling Gnome should enable all used components.

I agree with this as well. It's actually pretty easy to forget to enable xserver when you'd think that would be enabled implicitly.
