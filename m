From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Thu, 16 Feb 2023 20:10:04 +0000
Message-ID: <215693.rc1108975921@nixpkgs.nixlore.dev>
In-Reply-To: <215693.patch.d2c34a858330@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.patch.d2c34a858330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1108975921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13627,6 +13627,17 @@
> [...]
> +    github = "slwst";
> +    githubId = 11047377;
> +    name = "slwst";
> +    keys = [
> +      {
> +        fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";
> +      }
> +    ];

```suggestion
    keys = [{
      fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";
    }];
```
