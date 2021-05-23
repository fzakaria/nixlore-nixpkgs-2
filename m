From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: init at 20200726
Date: Sun, 23 May 2021 15:32:02 +0000
Message-ID: <121999.rc637563270@nixpkgs.nixlore.dev>
In-Reply-To: <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
References: <121999@nixpkgs.nixlore.dev> <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121999#discussion_r637563270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4251,6 +4251,10 @@ in
>  
>    xkcdpass = with python3Packages; toPythonApplication xkcdpass;
>  
> +  xjobs = callPackage ../tools/misc/xjobs {
> +    inherit installShellFiles flex ncurses which;
> +  };

```suggestion
  xjobs = callPackage ../tools/misc/xjobs { };
```

This is done automatically.
