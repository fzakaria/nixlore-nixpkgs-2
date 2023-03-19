From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Sun, 19 Mar 2023 00:01:58 +0000
Message-ID: <221531.rc1141216951@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1141216951
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/singeli.nix b/pkgs/development/interpreters/bqn/cbqn/singeli.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp -r $src $out/dev
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mlochbaum/Singeli";
> +    description = "High-level interface for low-level programming";

```suggestion
    description = "A metaprogramming DSL for SIMD";
```
