From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Tue, 11 Jul 2023 15:09:34 +0000
Message-ID: <234486.rc1259885660@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1259885660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libadwaita
> +    (python3.withPackages (p:
> +      with p; [
> +        pillow
> +        pygobject3
> +        pyyaml
> +        requests
> +      ]))

```suggestion
    (python3.withPackages (p: with p; [
      pillow
      pygobject3
      pyyaml
      requests
    ]))
```
