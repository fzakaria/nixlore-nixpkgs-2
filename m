From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pint-pandas: init at 0.2
Date: Wed, 23 Mar 2022 04:21:15 +0000
Message-ID: <165138.rc832833709@nixpkgs.nixlore.dev>
In-Reply-To: <165138.patch.7eaa1c88e970@nixpkgs.nixlore.dev>
References: <165138@nixpkgs.nixlore.dev> <165138.patch.7eaa1c88e970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165138#discussion_r832833709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pint-pandas/default.nix b/pkgs/development/python-modules/pint-pandas/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Pandas support for pint";
> +    license = licenses.bsd3;
> +    homepage = "https://github.com/hgrecco/pint-pandas";
> +    maintainers = with maintainers; [ doronbehar ];
> +  };
> +
> +}

```suggestion
  };
}
```
