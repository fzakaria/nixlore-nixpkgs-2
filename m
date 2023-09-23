From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armbian-firmware: init at unstable-2023-09-16
Date: Sat, 23 Sep 2023 14:42:45 +0000
Message-ID: <256265.rc1335021185@nixpkgs.nixlore.dev>
In-Reply-To: <256265.patch.8de99dd1cea4@nixpkgs.nixlore.dev>
References: <256265@nixpkgs.nixlore.dev> <256265.patch.8de99dd1cea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256265#discussion_r1335021185
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/armbian-firmware/package.nix b/pkgs/by-name/ar/armbian-firmware/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Firmware blobs do not need fixing and should not be modified
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  meta = with lib; {
> +    description = "Firmware from Armbian";
> +    homepage = "https://github.com/armbian/firmware";
> +    license = licenses.unfreeRedistributableFirmware;

I'm not sure they are redistributable (at least no license information in the repo), just use `licenses.unfree` instead?
