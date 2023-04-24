From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarsi: init at 0.1.0
Date: Mon, 24 Apr 2023 11:12:37 +0000
Message-ID: <227619.rc1175134855@nixpkgs.nixlore.dev>
In-Reply-To: <227619.patch.cbf6ac668208@nixpkgs.nixlore.dev>
References: <227619@nixpkgs.nixlore.dev> <227619.patch.cbf6ac668208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227619#discussion_r1175134855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yarsi/default.nix b/pkgs/tools/misc/yarsi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-jyiKB2VdCRUzLjD8XaFQOIkgI6gE8uM0ztx4vqd6SrM=";
> +  };
> +
> +  cargoHash = "sha256-yr43w53SrdFR2LhYwt6lh4mdNV98vc8XEAFn2JUsfn8=";
> +
> +
> +  meta = with lib; {

```suggestion
  cargoHash = "sha256-yr43w53SrdFR2LhYwt6lh4mdNV98vc8XEAFn2JUsfn8=";

  meta = with lib; {
```
