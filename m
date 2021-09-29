From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 22:00:32 +0000
Message-ID: <137069.rc718915129@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.947dc6cbc015@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.947dc6cbc015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718915129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -1,26 +1,12 @@
> [...]
> -  meta = with lib; {
> -    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
> -    homepage = "https://github.com/serge-sans-paille/gast/";
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ jyp cpcloud ];
> +  gast_0_5 = self.callPackage ./common.nix {
> +    version = "0.5.2";
> +    sha256 = "sha256:05vysdd9hlivq91xyspsjj560xfsjcsjp8491cl0j4p5b1lsmzxa";

```suggestion
    sha256 = "05vysdd9hlivq91xyspsjj560xfsjcsjp8491cl0j4p5b1lsmzxa";
```
