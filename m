From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:04:42 +0000
Message-ID: <254813.rc1367022176@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367022176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
> @@ -0,0 +1,31 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [
> +        coreutils findutils gawk rosenpass wireguard-tools
> +      ]}
> +  '';
> +
> +  meta = rosenpass.meta // {
> +    description = rosenpass.meta.description
> +      + " This package contains `rp`, which is a script that wraps the `rosenpass` binary.";

```suggestion
    description = "This package contains rosepass' `rp`, which is a script that wraps the `rosenpass` binary.";
```
