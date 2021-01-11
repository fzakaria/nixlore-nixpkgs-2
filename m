From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 01:43:32 +0000
Message-ID: <108491.c757585345@nixpkgs.nixlore.dev>
In-Reply-To: <108491@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#issuecomment-757585345
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h wrote:
> Do we also want to define a `fish-unwrapped` package and redefine `fish = wrapFish fish-unwrapped { };` as we do with e.g. `neovim`? Right now, I don't think there's much point, but in the future it might be more beneficial (and e.g. we might want to get this in at the same time we introduce the wrapper).

I don't see any use case currently either. I think this would be prone to breakage since we would mess-up with environment initialisation, so I think that a proper, separate pull request would be needed to get that done properly. The standalone wrapper is nevertheless still useful both for maintainers and users who might want to test plugins.
