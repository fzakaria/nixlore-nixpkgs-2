From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sun, 21 Mar 2021 03:24:18 +0000
Message-ID: <94661.rc598213852@nixpkgs.nixlore.dev>
In-Reply-To: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r598213852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    description = "Pythonic interface to fzf";
> +    homepage = "https://github.com/dahlia/iterfzf";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ swflint ];
> +  };
> +
> +}

```suggestion
  };
}
```
