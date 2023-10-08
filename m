From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sun, 08 Oct 2023 18:46:25 +0000
Message-ID: <255185.rc1349760008@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1349760008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +in stdenv.mkDerivation {
> +  pname = "segger-jlink";
> +  inherit src version;
> +
> +  # Currently blocked by patchelf bug
> +  # https://github.com/NixOS/patchelf/pull/275
> +  #runtimeDependencies = [ udev ];

Isn't this fixed in patchelf 0.13?
