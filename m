From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophis: init at 2019-04-13
Date: Sun, 14 Feb 2021 23:06:22 +0000
Message-ID: <113150.rc575879182@nixpkgs.nixlore.dev>
In-Reply-To: <113150.patch.d4f220e56e97@nixpkgs.nixlore.dev>
References: <113150@nixpkgs.nixlore.dev> <113150.patch.d4f220e56e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113150#discussion_r575879182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ophis/default.nix b/pkgs/development/compilers/ophis/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "Ophis";
> +    rev = "99f074da278d4ec80689c0e22e20c5552ea12512";
> +    sha256 = "2x8vwLTSngqQqmVrVh/mM4peATgaRqOSwrfm5XCkg/g=";
> +  };
> +
> +  postPatch = ''
> +    cd src
> +  '';

```suggestion
  sourceRoot = "./src";
```
