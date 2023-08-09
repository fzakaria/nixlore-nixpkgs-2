From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 05:46:51 +0000
Message-ID: <247256.rc1287977672@nixpkgs.nixlore.dev>
In-Reply-To: <247256@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1287977672
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
> @@ -18,6 +19,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>        environment.systemPackages = [ pkgs.freerdp ];
>        services.xrdp.enable = true;
>        services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
> +      hardware.pulseaudio.enable = true;

Is pulseaudio required or does pipewire-pulse compat work, if it does then perhaps test that too
