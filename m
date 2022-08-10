From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/klipper: configuration section sorting problem
Date: Wed, 10 Aug 2022 11:09:34 +0000
Message-ID: <185881.c1210523460@nixpkgs.nixlore.dev>
In-Reply-To: <185881@nixpkgs.nixlore.dev>
References: <185881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185881#issuecomment-1210523460
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is difficult to achieve in Nix, as it does not preserve the order of attribute sets internally.

See also: https://github.com/NixOS/nixpkgs/issues/81986

I'm not sure how to fix this on the Nix side, as these would look uglier than your workaround. Does it make sense to bring this upstream, so that klipper's parser does not assume any ordering?
