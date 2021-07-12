From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Mon, 12 Jul 2021 09:39:36 +0000
Message-ID: <121601.rc667780565@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc665793208@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc665793208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r667780565
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  platform = supported.${system} or (throw "unsupported platform ${system}");
> +
> +  version = "750";
> +
> +  url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
> +
> +  throwLicense = throw ''

Thank you, added it in an extra commit for now. Will squash once we found a good way to move `JLink` folder.
