From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 15 Aug 2023 11:27:38 +0000
Message-ID: <234615.rc1294473140@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1291844088@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1291844088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1294473140
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,266 @@
> +# This file is based on https://github.com/nix-community/home-manager
> +# Copyright (c) 2017-2022 Home Manager contributors
> +#
> +# A partial and basic implementation of GVariant formatted strings. See https://docs.gtk.org/glib/gvariant-format-strings.html
> +# for detauls.
> +#
> +# Note, this API is not considered fully stable and it might therefore
> +# change in backwards incompatible ways without prior notice.

Do we need to wait for that?
