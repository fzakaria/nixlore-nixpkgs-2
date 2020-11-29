From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sun, 29 Nov 2020 10:06:03 +0000
Message-ID: <104658.rc532185981@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc532011216@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc532011216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532185981
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -0,0 +1,33 @@
> [...]
> +          '';
> +        };
> +      };
> +    };
> +
> +    config = mkIf (im.enabled == "fcitx5") {
> +      i18n.inputMethod.package = fcitx5Package;
> +

It seems that is indeed [enough](https://github.com/fcitx/fcitx5/blob/5db1e2fb749e8f9123c6d5ec1fa3537ec9f1e7a5/src/lib/fcitx-utils/standardpath.cpp#L83-L95)
