From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Sat, 18 Mar 2023 23:55:41 +0000
Message-ID: <221531.rc1141216133@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1141216133
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix b/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -D $src/gen/{compiles,explain,formatter,runtime0,runtime1,src} -t $out/dev
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dzaima/cbqnBytecode";
> +    description = "Precompiled bytecode of CBQN ";

```suggestion
    description = "CBQN precompiled bytecode";
```
