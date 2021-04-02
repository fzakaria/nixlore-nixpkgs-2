From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Fri, 02 Apr 2021 16:08:00 +0000
Message-ID: <117955.rc606304496@nixpkgs.nixlore.dev>
In-Reply-To: <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r606304496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +      usage:
> +      modprobe nullfs
> +      mkdir /tmp/nullfs
> +      mount -t nullfs nullfs /tmp/nullfs
> +    '';
> +    homepage = "https://github.com/abbbi/nullfsvfs";
> +    license = licenses.gpl1;

```suggestion
    license = licenses.gpl1Only;
```
