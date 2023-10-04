From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucredstash: 0.9.0 -> 0.9.2
Date: Wed, 04 Oct 2023 08:22:48 +0000
Message-ID: <258931.rc1345400201@nixpkgs.nixlore.dev>
In-Reply-To: <258931.patch.c02efa494447@nixpkgs.nixlore.dev>
References: <258931@nixpkgs.nixlore.dev> <258931.patch.c02efa494447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258931#discussion_r1345400201
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rucredstash/default.nix b/pkgs/tools/security/rucredstash/default.nix
> @@ -1,35 +1,28 @@
> [...]
> +    [ lib.optional stdenv.isDarwin Security ];
> +
> +  cargoSha256 = "sha256-TYobVjjzrK3gprZcYyY98EvdASkq4urB+WiLlbJbwmk=";
>  
>    meta = with lib; {
> -    description = "Rust port for credstash. Manages credentials securely in AWS cloud";
> +    description =
> +      "Rust port for credstash. Manages credentials securely in AWS cloud.";

```suggestion
    description = "Utility for managing credentials securely in AWS cloud";
```
