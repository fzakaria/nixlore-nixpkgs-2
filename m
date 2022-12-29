From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Thu, 29 Dec 2022 00:44:21 +0000
Message-ID: <208157.rc1058671574@nixpkgs.nixlore.dev>
In-Reply-To: <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1058671574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -1,46 +1,63 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-LXZ6n1oCbPa0taVbUZf52mGECrzXIcF8EaMVJ30rMtc=";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-L6EGterkZ8EB6xSnJDZ3IMuOumpTpEGnU74X3UgC7k0=";
>    };
>  
>    # Requires pythonfuzz, which I've found difficult to package

```suggestion
```
