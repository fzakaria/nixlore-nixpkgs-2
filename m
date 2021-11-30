From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 19:56:47 +0000
Message-ID: <147567.rc759614229@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759614229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/installApplication/default.nix b/pkgs/os-specific/darwin/installApplication/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      fi
> +    '';
> +
> +  meta = with lib; {
> +    description = description;
> +    homepage = homepage;
> +    license = licenses."${license}";
> +    maintainers = forEach maintainers (x: maintainers."${maintainer}");

This is not how this is normally done. Normally meta is just inherited as is or the inputs override some defaults.
