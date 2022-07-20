From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Wed, 20 Jul 2022 19:56:25 +0000
Message-ID: <181237.c1190695630@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1190695630
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see!
> 
> I just tried this on `nixpkgs-unstable-small`, and the problem is fixed! Thank you!
> 
> @QuantMint is it Ok for you to close?

The problem isn't fixed yet, when NetworkManager-wait-online gets disabled networkmanager doesn't start at all.
