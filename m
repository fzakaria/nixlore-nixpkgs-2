From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mirage-crypto*:_0.7.0_=E2=86=92_0?= =?utf-8?q?.8.0?=
Date: Fri, 19 Jun 2020 19:43:59 +0000
Message-ID: <91106.rc443015904@nixpkgs.nixlore.dev>
In-Reply-To: <91106.patch.0941b87d9a29@nixpkgs.nixlore.dev>
References: <91106@nixpkgs.nixlore.dev> <91106.patch.0941b87d9a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91106#discussion_r443015904
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
> @@ -0,0 +1,18 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ mirage-unix mirage-clock-unix mirage-time-unix ];
> +
> +  propagatedBuildInputs = [ duration cstruct mirage-crypto-rng mirage-runtime
> +                            mirage-time mirage-clock ];
> +
> +  meta = mirage-crypto-rng.meta // {
> +    description = "A cryptographically secure PRNG";

```suggestion
    description = "Entropy collection for a cryptographically secure PRNG";
```
