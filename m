From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:30:30 +0000
Message-ID: <234615.rc1227367655@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227367655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> +# This file is taken from https://github.com/nix-community/home-manager
> +# Copyright (c) 2017-2022 Home Manager contributors
> +#
> +# A partial and basic implementation of GVariant formatted strings.

Add link to the format string reference: https://docs.gtk.org/glib/gvariant-format-strings.html

Also for `toString`, which returns the text format: https://docs.gtk.org/glib/gvariant-text.html
