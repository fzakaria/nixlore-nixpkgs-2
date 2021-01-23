From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:25:45 +0000
Message-ID: <109393.rc563158684@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563158684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/ensure-clef-account b/pkgs/applications/networking/bee/ensure-clef-account
> @@ -0,0 +1,43 @@
> [...]
> +
> +# NOTE This file is called by the systemd service in its preStart
> +# hook, but it's not Nix specific in any way. Ideally, the same file
> +# should be called from the postinst scripts of the other packages,
> +# but... the world is not ideal.
> +
> +# What follows was extracted from, and should be in sync with
> +# https://github.com/ethersphere/bee-clef/tree/master/packaging

Either install from the source distribution or use `fetchurl`, no need to vendor this.
