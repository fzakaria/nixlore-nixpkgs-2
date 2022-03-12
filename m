From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Sat, 12 Mar 2022 20:58:43 +0000
Message-ID: <163226.rc825349823@nixpkgs.nixlore.dev>
In-Reply-To: <163226@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r825349823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/persistent-evdev/persistent-evdev-udev-rules.nix b/pkgs/servers/persistent-evdev/persistent-evdev-udev-rules.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "persistent-evdev-udev-rules";
> +  version = "unstable-2020-07-15";
> +
> +  udevRules = fetchurl {
> +    url = "https://raw.githubusercontent.com/aiberia/persistent-evdev/master/udev/60-persistent-input-uinput.rules";

Please download a specific commit.
