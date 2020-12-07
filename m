From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 07 Dec 2020 16:30:05 +0000
Message-ID: <104658.rc537645374@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r537645374
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -0,0 +1,33 @@
> [...]
> +      };
> +    };
> +
> +    config = mkIf (im.enabled == "fcitx5") {
> +      i18n.inputMethod.package = fcitx5Package;
> +
> +      environment.variables = {
> +        INPUT_METHOD = "fcitx5";

I don't know if nix has anything special about this, if not, INPUT_METHOD is only a opensuse specific variable.
