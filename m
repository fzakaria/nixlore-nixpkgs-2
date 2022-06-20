From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 02:30:18 +0000
Message-ID: <158486.rc901209033@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901014713@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901014713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901209033
X-GitHub-Login: ShamrockLee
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

I haven't heard about that. Sound's cool!
