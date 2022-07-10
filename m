From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 10 Jul 2022 21:10:05 +0000
Message-ID: <181013.rc917447003@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc917443158@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc917443158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r917447003
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,180 @@
> [...]
> +              The cache directory for peroxide.
> +
> +              <warning>
> +                This <emphasis>must</emphasis> be a subdirectory of
> +                <xref linked="opt-services.peroxide.stateDir"/>
> +              </warning>
> +            '';
> +          };

Me neither, now that you mentioned it.  We still need to set the `CacheDir` peroxide setting because the default won't work on NixOS, but I have moved it to outside the user-configurable options.
