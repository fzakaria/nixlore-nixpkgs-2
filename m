From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Mar 2021 17:03:01 +0000
Message-ID: <112477.c797624889@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-797624889
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only problem I see is that if those environment variables need to be secret, then we need to at least document how those should be handled (i.e. not in the nix store).

Yes! This should be possible with the `elixirConf` format that I'm proposing (see [here](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/nixos/modules/services/web-apps/mobilizon.nix#L113-L114) for an example). Haven't gotten around to writing the documentation yet ^^
