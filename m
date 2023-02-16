From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuckr: init at 0.7.0
Date: Thu, 16 Feb 2023 11:49:34 +0000
Message-ID: <216544.rc1108368211@nixpkgs.nixlore.dev>
In-Reply-To: <216544.rc1107946453@nixpkgs.nixlore.dev>
References: <216544@nixpkgs.nixlore.dev> <216544.rc1107946453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216544#discussion_r1108368211
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuckr/default.nix b/pkgs/applications/misc/tuckr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "sha256-mpI0iAGMIzGGdObH5bfyA3iioNdquzLDZoSWxbAOsJ0=";
> +  };
> +
> +  cargoPatches = [ ./fix-build.patch ]; # Cargo.lock is not up-to-date
> +
> +  cargoSha256 = "sha256-tm8fS8IWxWF4Vh+3QaCiruglZijdOic34vfAyxflDNM=";

Yes
