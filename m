From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable the Systemd remote support
Date: Sun, 01 Nov 2020 13:43:42 +0000
Message-ID: <102244.rc515624006@nixpkgs.nixlore.dev>
In-Reply-To: <102244.patch.64198687443f@nixpkgs.nixlore.dev>
References: <102244@nixpkgs.nixlore.dev> <102244.patch.64198687443f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102244#discussion_r515624006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -112,7 +112,6 @@ in stdenv.mkDerivation {
>      "-Dhostnamed=true"
>      "-Dnetworkd=true"
>      "-Dportabled=false"
> -    "-Dremote=false"

This should be set explicitly to true, not implicitly use defaults.
