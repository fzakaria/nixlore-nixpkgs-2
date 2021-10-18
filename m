From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Mon, 18 Oct 2021 01:40:41 +0000
Message-ID: <140513.c945276218@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-945276218
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Absolutely I can try applying these patches. This isn't something I have done before, so I'm not sure how to accomplish it. If there's a resource you can share of applying a patch I can probably figure out how to apply the ones you've linked. I'm guessing there's a way to via an overlay or similar?

You can clone the Nixpkgs repository, apply the patch with `git apply` then use `env NIX_PATH=nixpkgs=/path/to/nixpkgs:nixos-config=/path/to/configuration.nix nixos-rebuild boot` (do not forget to adjust the path).
