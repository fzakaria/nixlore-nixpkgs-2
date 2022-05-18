From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Wed, 18 May 2022 16:52:56 +0000
Message-ID: <160061.rc876127382@nixpkgs.nixlore.dev>
In-Reply-To: <160061.rc857181723@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev> <160061.rc857181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#discussion_r876127382
X-GitHub-Login: roberth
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

I'd say this is a good suggestion, but I'm hesitant to apply it, as subflakes are quite broken still.
