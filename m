From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 16:39:26 +0000
Message-ID: <158486.rc854344587@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc853464984@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc853464984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r854344587
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +, bash
> +, coreutils
> +, which
> +, makeWrapper
> +, cryptsetup
> +, squashfsTools
> +, nvidia-docker # For nvidia-container-cli
> +, glibc # For ldconfig needed by nvidia-container-cli

Sorry, but I'm familiar with neither nvidia nor ldconfig. Could you tell me more about them?

I added them simply because it asked for it during build.
