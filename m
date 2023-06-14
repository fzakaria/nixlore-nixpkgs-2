From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 07:04:37 +0000
Message-ID: <234615.rc1229114025@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227405362@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227405362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229114025
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> +# This file is taken from https://github.com/nix-community/home-manager

If you copy https://github.com/nix-community/home-manager/blob/5db22bce05c776057fdb289da17f6c12049c4624/tests/lib/types/gvariant-merge.nix (replacing `home.file` + `nmt.scripts` by direct `assertions`), it could probably go to to `lib/tests/modules/gvariant.nix`.
