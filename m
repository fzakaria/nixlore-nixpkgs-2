From: "pulsation" <pulsation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quisk: init at 4.1.72
Date: Sat, 25 Jul 2020 19:56:06 +0000
Message-ID: <93833.rc460440839@nixpkgs.nixlore.dev>
In-Reply-To: <93833.rc460433544@nixpkgs.nixlore.dev>
References: <93833@nixpkgs.nixlore.dev> <93833.rc460433544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93833#discussion_r460440839
X-GitHub-Login: pulsation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/quisk/default.nix b/pkgs/applications/radio/quisk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      signal, converts it to I/Q data and sends it to the hardware.
> +      
> +      Quisk can be used with SoftRock, Hermes Lite 2, HiQSDR, Odyssey and many 
> +      radios that use the Hermes protocol. Quisk can connect to digital 
> +      programs like Fldigi and WSJT-X. Quisk can be connected to other software 
> +      like N1MM+ and software that uses Hamlib.
> +    '';
> +    license = licenses.gpl2;

Corrected, thanks for pointing this out!
