From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve zs-apc-spdu-ctl
Date: Sun, 28 Mar 2021 03:33:46 +0000
Message-ID: <116015.rc602824539@nixpkgs.nixlore.dev>
In-Reply-To: <116015.patch.744fd84d7fbb@nixpkgs.nixlore.dev>
References: <116015@nixpkgs.nixlore.dev> <116015.patch.744fd84d7fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116015#discussion_r602824539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zs-apc-spdu.nix b/nixos/modules/programs/zs-apc-spdu.nix
> @@ -0,0 +1,74 @@
> [...]
> +      # may contain sensitive information
> +      # the user should set an appropriate group
> +      mode = mkDefault "0440";
> +      group = mkDefault "wheel";
> +    };
> +  };
> +
> +}

```suggestion
  };
}
```
