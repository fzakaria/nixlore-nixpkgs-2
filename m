From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:55:27 +0000
Message-ID: <144761.rc743871456@nixpkgs.nixlore.dev>
In-Reply-To: <144761.rc743835764@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.rc743835764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743871456
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-configs/default.nix b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    cp -r "src/lib/udev/rules.d" $out/lib/udev
> +    cp "src/lib/udev/google_nvme_id" $out/bin
> +    cp "src/usr/bin/google_set_multiqueue" $out/bin
> +
> +
> +    # sysctl snippets will be used by google-compute-config.nix
> +    cp -r "src/etc/sysctl.d" $out

Ignoring unless proven it could backfire.
