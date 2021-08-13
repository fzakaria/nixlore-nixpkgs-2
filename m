From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Fri, 13 Aug 2021 15:40:46 +0000
Message-ID: <133542.rc688608649@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688076712@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688076712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688608649
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -10,7 +10,7 @@
>  , semver
>  , setuptools
>  , wheel
> -, pinentry
> +, pinentry-gtk2

> The converse is equally strange.

How?

> I don't think many users will care about the choice, as long as the choice between graphical and terminal was made appropriately.

Any time you opt for terminal pinentry you risk to get surprising results once some other graphical tool tries to call your "terminal" tool.
