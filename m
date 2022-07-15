From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:45:07 +0000
Message-ID: <181596.rc922292054@nixpkgs.nixlore.dev>
In-Reply-To: <181596.r1040473132@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.r1040473132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922292054
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/zfs.nix b/pkgs/servers/monitoring/plugins/zfs.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp ${n}.py $out/bin/${n}
> +    chmod +x $out/bin/${n}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Check the health, capacity, fragmentation, and other things for use with Nagios monitoring";
> +    homepage = "https://github.com/zlacelle/nagios_check_zfs_linux";
> +    license = licenses.gpl3;

This should be either `gpl3Only` or `gpl3Plus`.
