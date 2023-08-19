From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sat, 19 Aug 2023 13:36:04 +0000
Message-ID: <247256.rc1299187507@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287977672@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287977672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1299187507
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
> @@ -18,6 +19,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>        environment.systemPackages = [ pkgs.freerdp ];
>        services.xrdp.enable = true;
>        services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
> +      hardware.pulseaudio.enable = true;

Did you get around to testing this?
