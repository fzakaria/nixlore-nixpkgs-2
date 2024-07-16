From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Tue, 16 Jul 2024 14:26:36 +0000
Message-ID: <194957.rc1679519710@nixpkgs.nixlore.dev>
In-Reply-To: <194957@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1679519710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -27,15 +36,15 @@ in
> [...]
> +      example = [ ''
>          FRIENDLYNAME      "Some serial reader"
>          DEVICENAME        /dev/ttyS0
>          LIBPATH           /path/to/serial_reader.so
> -        CHANNELID         1
> -      '';
> +        CHANNELID         1''
> +      ];

```suggestion
        CHANNELID         1
      '' ];
```
otherwise the intendation is rendered wrong in the manual
