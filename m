From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Wed, 08 Mar 2023 22:16:25 +0000
Message-ID: <206817.rc1130123395@nixpkgs.nixlore.dev>
In-Reply-To: <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1130123395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    };
> +
> +    cargoHash = "sha256-D/Y4JEVmnjkRynzLqWvrct+1jb6DNlbHNizvRAVfzpI=";
> +
> +    nativeBuildInputs = [ perl ];
> +
> +    meta = geph-meta // {
> +      mainProgram = "geph4-client";

```suggestion
```
