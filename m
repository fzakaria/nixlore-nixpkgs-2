From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.lifelines: init at 0.27.4
Date: Wed, 26 Oct 2022 18:11:02 +0000
Message-ID: <193990.rc1006026200@nixpkgs.nixlore.dev>
In-Reply-To: <193990.patch.76c19e9e2fd7@nixpkgs.nixlore.dev>
References: <193990@nixpkgs.nixlore.dev> <193990.patch.76c19e9e2fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193990#discussion_r1006026200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autograd-gamma/default.nix b/pkgs/development/python-modules/autograd-gamma/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/CamDavidsonPilon/autograd-gamma";
> +    description = "Autograd compatible approximations to the gamma family of functions";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ swflint ];
> +  };
> +
> +}

```suggestion
  };
}
```
