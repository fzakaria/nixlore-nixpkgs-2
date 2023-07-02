From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Chili sddm theme
Date: Sun, 02 Jul 2023 15:21:48 +0000
Message-ID: <224352.rc1249572265@nixpkgs.nixlore.dev>
In-Reply-To: <224352.patch.ab01576cb157@nixpkgs.nixlore.dev>
References: <224352@nixpkgs.nixlore.dev> <224352.patch.ab01576cb157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224352#discussion_r1249572265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chili-sddm/default.nix b/pkgs/data/themes/chili-sddm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mv * $out/share/sddm/themes/chili/
> +  '';
> +
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +
> +    echo ${qtgraphicaleffects} \
> +         >> $out/nix-support/propagated-user-env-packages

```suggestion
    echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
```
