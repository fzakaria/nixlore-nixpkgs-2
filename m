From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: init at 1.8.1
Date: Fri, 27 Nov 2020 23:52:55 +0000
Message-ID: <99608.rc531809473@nixpkgs.nixlore.dev>
In-Reply-To: <99608.patch.c7c2e2f54f8e@nixpkgs.nixlore.dev>
References: <99608@nixpkgs.nixlore.dev> <99608.patch.c7c2e2f54f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99608#discussion_r531809473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mas/default.nix b/pkgs/os-specific/darwin/mas/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Mac App Store command line interface";
> +    homepage = "https://github.com/mas-cli/mas";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ zachcoyle ];
> +    platforms = platforms.darwin;
> +  };
> +

```suggestion
```
