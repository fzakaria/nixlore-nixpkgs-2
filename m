From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fioctl: init at v0.14.1
Date: Thu, 11 Mar 2021 20:17:38 +0000
Message-ID: <115885.rc592692246@nixpkgs.nixlore.dev>
In-Reply-To: <115885.patch.5c6f1d416f85@nixpkgs.nixlore.dev>
References: <115885@nixpkgs.nixlore.dev> <115885.patch.5c6f1d416f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115885#discussion_r592692246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fioctl/default.nix b/pkgs/tools/admin/fioctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple CLI to manage your Foundries Factory ";
> +    homepage = https://github.com/foundriesio/fioctl;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ nixinator matthewcroughan ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

set by buildGoModule
