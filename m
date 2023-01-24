From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 03:15:08 +0000
Message-ID: <211673.rc1084781392@nixpkgs.nixlore.dev>
In-Reply-To: <211673.rc1084733582@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.rc1084733582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084781392
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "BL32 firmware for A3700 SOCs";
> +    longDescription = ''
> +        This package contains firmware source code for a3700 chips by Marvell
> +    '';
> +    license = licenses.unfreeRedistributableFirmware;

I have asked Pali, one of the developers, to provide more information.  Hopefully, that's in the form of a license text in the repo.
