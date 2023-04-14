From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Fri, 14 Apr 2023 14:23:19 +0000
Message-ID: <226008.rc1166903588@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1166903588
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      It has many functions specifically meant for reverse engineering data found on the CAN bus:
> +      - Ability to capture even very highly loaded buses
> +      - Ability to connect to many dongles simultaneously
> +      - Scan captured traffic for data that looks coherent
> +      - Show ASCII of captured data to find things like VIN numbers and traffic to and from the radio
> +      - Graph data found on the bus
> +      - Load and Save many different file formats common to CAN capture tools (Vector captures, Microchip, CANDo, PCAN, and many more)
> +      - Load and Save DBC files. DBC files are used to store definitions for how data are formatted on the bus. You can turn the raw data into things like a RPM, odometer readings, and more.

Please hard-wrap long lines. It's markdown, so it won't affect the rendering
