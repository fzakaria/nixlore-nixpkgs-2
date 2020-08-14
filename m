From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnifalcon: init at 1.1
Date: Fri, 14 Aug 2020 09:05:08 +0000
Message-ID: <95355.rc470503933@nixpkgs.nixlore.dev>
In-Reply-To: <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
References: <95355@nixpkgs.nixlore.dev> <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95355#discussion_r470503933
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnifalcon/default.nix b/pkgs/development/libraries/libnifalcon/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +        in NovInt’s drivers (the novint.bin file in TestUtilties and the
> +        nifalcon_test_fw files for the library source). This firmware is
> +        distributed in the firmware directory of the source distribution, and
> +        is required for the findfalcons utility to run.
> +      '';
> +
> +    maintainers = with maintainers; [ wesliao ];
> +  };

Please set meta.platforms, see [nixpkgs manual](https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages) for details:
> Platforms should be set or the package will not get binary substitutes.
