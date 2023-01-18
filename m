From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Wed, 18 Jan 2023 13:37:49 +0000
Message-ID: <196556.rc1073545766@nixpkgs.nixlore.dev>
In-Reply-To: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1073545766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc/
> +    cp devices/ec_generic.ko $out/lib/modules/${kernel.modDirVersion}/misc/
> +    cp master/ec_master.ko $out/lib/modules/${kernel.modDirVersion}/misc/
> +  '';
> +
> +  meta = with lib; {
> +    description = "IgH EtherCAT Master for Linux";
> +    homepage = "https://github.com/etherlab.org/ethercat";

That page does not exist
