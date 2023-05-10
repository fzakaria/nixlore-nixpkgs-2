From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Wed, 10 May 2023 19:21:58 +0000
Message-ID: <231096.rc1190310195@nixpkgs.nixlore.dev>
In-Reply-To: <231096.patch.3142dd9827a5@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev> <231096.patch.3142dd9827a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#discussion_r1190310195
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vector.nix b/nixos/tests/vector.nix
> @@ -13,6 +13,7 @@ with pkgs.lib;
>        services.vector = {
>          enable = true;
>          journaldAccess = true;
> +        package = pkgs.vector;

```suggestion
```

Not needed.
