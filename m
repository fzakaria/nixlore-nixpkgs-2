From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra: init at 0.13.3
Date: Sun, 05 Jun 2022 09:47:34 +0000
Message-ID: <176009.rc889672938@nixpkgs.nixlore.dev>
In-Reply-To: <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev> <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009#discussion_r889672938
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27398,6 +27398,8 @@ with pkgs;
>  
>    imgp = python3Packages.callPackage ../applications/graphics/imgp { };
>  
> +  infra = callPackage ../applications/networking/cluster/infra { };

```
if stdenv.hostPlatform.isDarwin then buildGoModule = buildGo117Module;
```

NOTE: Did not tested but should work :P
