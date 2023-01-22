From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sun, 22 Jan 2023 03:11:33 +0000
Message-ID: <209733.rc1083383932@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1083383932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,30 @@
> [...]
> +        To grant access to a user, it must be part of dialout group:
> +        `users.users.alice.extraGroups = [ "dialout" ];`"
> +      '');
> +      package = lib.mkPackageOptionMD pkgs "qdmr" { };
> +    };
> +  };
> +
> +  ###### implementation

```suggestion
```
