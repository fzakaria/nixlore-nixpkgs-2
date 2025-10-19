From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 13:54:00 +0000
Message-ID: <158513.rc2443324488@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.12f069b61061@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.12f069b61061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443324488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
> @@ -0,0 +1,274 @@
> [...]
> +          asks for the password so the following modules in the stack can
> +          use the `use_authtok` ({manpage}`pam_unix(8)`) option.
> +        '';
> +      };
> +    };
> +  };
> +
> +  generate =

By `pkgs.formats` convention, this would generate a derivation.
