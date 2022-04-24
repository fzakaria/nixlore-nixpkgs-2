From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Sun, 24 Apr 2022 21:33:22 +0000
Message-ID: <160061.rc857181723@nixpkgs.nixlore.dev>
In-Reply-To: <160061.patch.fd55dc9c6b49@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev> <160061.patch.fd55dc9c6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#discussion_r857181723
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -3,7 +3,9 @@
>  {
>    description = "A collection of packages for the Nix package manager";
>  
> -  outputs = { self }:
> +  inputs.parameters.url = "github:NixOS/nixpkgs/default-parameters";

```suggestion
  inputs.parameters.url = ./default-params;
```
