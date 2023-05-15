From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootctl: init at 1.1-6
Date: Mon, 15 May 2023 14:56:41 +0000
Message-ID: <232051.rc1193965647@nixpkgs.nixlore.dev>
In-Reply-To: <232051.patch.190bf8b28146@nixpkgs.nixlore.dev>
References: <232051@nixpkgs.nixlore.dev> <232051.patch.190bf8b28146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232051#discussion_r1193965647
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlxbf-bootctl/default.nix b/pkgs/tools/misc/mlxbf-bootctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D mlxbf-bootctl $out/bin/mlxbf-bootctl
> +  '';
> +
> +  meta = with lib; {
> +    description = "Control BlueField boot partitions";
> +    homepage = "https://github.com/Mellanox/mlxbf-bootctl";
> +    license = licenses.bsd2;
> +    changelog = "https://github.com/Mellanox/mlxbf-bootctl/tags";

```suggestion
    changelog = "https://github.com/Mellanox/mlxbf-bootctl/tag/${version}";
```
?
