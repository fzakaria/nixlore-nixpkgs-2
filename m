From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:50:07 +0000
Message-ID: <158486.rc901014713@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,63 @@
> [...]
> +      repo = "singularity";
> +      rev = "v${version}";
> +      sha256 = "7NFAJpSxtWRGNU6dhxr5bnLTZbXhpTxt0NBvteG2pbQ=";
> +    };
> +
> +    # Update by running
> +    # nix-prefetch -E "{ sha256 }: ((import ./. { }).singularity-legacy.override { vendorSha256 = sha256; }).go-modules"
> +    # at the root directory of the Nixpkgs repository

Doesn't nix-update work?
