From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Tue, 25 Jul 2023 11:17:13 +0000
Message-ID: <243137.rc1273381829@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271609619@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271609619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1273381829
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake libopenblt ];
> +
> +  meta = with lib; {
> +    description = "BootCommander is a CLI program for performing firmware updates on a microcontroller that runs the OpenBLT bootloader";
> +    homepage = "https://www.feaser.com/openblt/doku.php?id=manual:bootcommander";
> +    license = licenses.gpl3;

gpl3 only
