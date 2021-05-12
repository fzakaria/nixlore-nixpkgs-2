From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: init
Date: Wed, 12 May 2021 23:43:39 +0000
Message-ID: <122784.rc631472380@nixpkgs.nixlore.dev>
In-Reply-To: <122784.rc631471625@nixpkgs.nixlore.dev>
References: <122784@nixpkgs.nixlore.dev> <122784.rc631471625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122784#discussion_r631472380
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-install-tools/default.nix b/pkgs/tools/nix/nixos-install-tools/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +      touch $out
> +    '';
> +  };
> +}).overrideAttrs (o: {
> +  inherit version;
> +  pname = "nixos-install-tools";
> +})

Having a `version` here is nice because it makes the console output a bit more useful. User might see a version they didn't expect and then correct their mistake.
