From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Fri, 18 Aug 2023 17:27:38 +0000
Message-ID: <247773.rc1298692026@nixpkgs.nixlore.dev>
In-Reply-To: <247773.patch.35b738907488@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.patch.35b738907488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1298692026
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16864,6 +16866,22 @@ with pkgs;
> [...]
> +          abi.name = "unknown";
> +        };
> +      };
> +    };
> +  }).overrideAttrs (old: {
> +    configureFlags = old.configureFlags ++ ["--set=build.docs=false"];
> +  });
> +

@nixos/rust: Any one of you opposed to this?  It's already in cache thanks to `lldap`.
Context: https://github.com/NixOS/nixpkgs/issues/89426
