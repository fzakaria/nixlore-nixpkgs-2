From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioztat: init at 1.1.0
Date: Tue, 08 Feb 2022 21:40:45 +0000
Message-ID: <157344.rc802082032@nixpkgs.nixlore.dev>
In-Reply-To: <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
References: <157344@nixpkgs.nixlore.dev> <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157344#discussion_r802082032
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ioztat/default.nix b/pkgs/tools/filesystems/ioztat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      operations issued in the current reporting interval. Viewing these
> +      statistics at the individual dataset level allows system administrators
> +      to identify storage "hot spots" in larger multi-tenant
> +      systems -- particularly those with many VMs or containers operating
> +      essentially independent workloads.
> +    '';
> +    license = licenses.bsd2;
> +    platforms = [platforms.linux platforms.freebsd];

Please keep formatting consistent -> add spaces
