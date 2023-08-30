From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 30 Aug 2023 12:58:39 +0000
Message-ID: <247256.rc1310236624@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287977672@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287977672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1310236624
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
> @@ -18,6 +19,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>        environment.systemPackages = [ pkgs.freerdp ];
>        services.xrdp.enable = true;
>        services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
> +      hardware.pulseaudio.enable = true;

And it seems there is no way. Should I comment the test on passthru.tests or remove completely?

https://github.com/NixOS/nixpkgs/issues/252260
