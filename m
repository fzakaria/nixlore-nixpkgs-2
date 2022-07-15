From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Fri, 15 Jul 2022 21:06:22 +0000
Message-ID: <170641.rc922516088@nixpkgs.nixlore.dev>
In-Reply-To: <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r922516088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ shrykewindgrace ];
> +    # it should work on darwin, too, but I do not have the expertise to make it work on nix
> +    # it has something to do with -lpthread
> +    broken = stdenv.isDarwin;
> +  };
> +
> +}

```suggestion
  };
}
```
