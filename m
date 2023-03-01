From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 00:21:59 +0000
Message-ID: <217728.rc1120964024@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1120964024
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
> +    owner = pname;
> +    repo = pname;
> +    rev = "7302b49da8b98d01ab82d23e5be74146065cffd8";
> +    hash = "sha256-PgVJezSUd/E3o1YigVto5KmQlflONrmKspOmAHSc5p4=";
>    };
>  
> +  patches = [
> +    ./add-option-for-installation-sysconfdir.patch

```suggestion
```

This patch does not seem to actually be necessary
