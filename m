From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove (accidental?) rust/rustc alias
Date: Tue, 09 May 2023 17:25:47 +0000
Message-ID: <230867.rc1188918466@nixpkgs.nixlore.dev>
In-Reply-To: <230867.patch.91488fb6db83@nixpkgs.nixlore.dev>
References: <230867@nixpkgs.nixlore.dev> <230867.patch.91488fb6db83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230867#discussion_r1188918466
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -121,9 +121,8 @@ rec {
>          ({
>            linux-kernel = args.linux-kernel or {};
>            gcc = args.gcc or {};
> -          rustc = args.rust or {};
>          } // platforms.select final)
> -        linux-kernel gcc rustc;
> +        linux-kernel gcc;

```suggestion
        linux-kernel gcc rustc;
```
