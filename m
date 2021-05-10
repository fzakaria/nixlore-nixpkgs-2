From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheesy-cli: init at 4.0.11
Date: Mon, 10 May 2021 23:04:17 +0000
Message-ID: <121531.rc629737293@nixpkgs.nixlore.dev>
In-Reply-To: <121531.patch.f944147dbb9b@nixpkgs.nixlore.dev>
References: <121531@nixpkgs.nixlore.dev> <121531.patch.f944147dbb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121531#discussion_r629737293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sheesy-cli/default.nix b/pkgs/tools/security/sheesy-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    inherit version pname;
> +    sha256 = "1l21ji9zqy8x1g2gvqwdhya505max07ibx1hh88s36k0jbvdb7xc";
> +  };
> +
> +  cargoSha256 = "159a5ph1gxwcgahyr8885lq3c1w76nxzfrfdpyqixqrr7jzx2rd3";
> +  cargoDepsName = pname;
> +
> +  cargoBuildFlags = [ "--bin sy" "--features" "${lib.concatStringsSep "," features}" ];

```suggestion
  cargoBuildFlags = [ "--bin sy" "--features" "vault,extract,completions,substitute,process" ];
```
