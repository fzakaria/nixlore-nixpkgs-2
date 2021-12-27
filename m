From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headsetcontrol: init at 2.6
Date: Mon, 27 Dec 2021 20:07:37 +0000
Message-ID: <152003.rc775632047@nixpkgs.nixlore.dev>
In-Reply-To: <152003.patch.cfe5cf106c49@nixpkgs.nixlore.dev>
References: <152003@nixpkgs.nixlore.dev> <152003.patch.cfe5cf106c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152003#discussion_r775632047
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/headsetcontrol/default.nix b/pkgs/tools/audio/headsetcontrol/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Sidetone and Battery status for Logitech G930, G533, G633, G933 SteelSeries Arctis 7/PRO 2019 and Corsair VOID (Pro)";
> +    longDescription = ''
> +      A tool to control certain aspects of USB-connected headsets on Linux. Currently,
> +      support is provided for adjusting sidetone, getting battery state, controlling
> +      LEDs, and setting the inactive time.
> +    '';
> +    homepage = "https://github.com/Sapd/HeadsetControl";
> +    license = licenses.gpl3;

Is this `gpl3Only` or `gpl3Plus`?
