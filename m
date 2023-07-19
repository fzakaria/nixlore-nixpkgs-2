From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 19 Jul 2023 10:13:02 +0000
Message-ID: <232070.rc1267866298@nixpkgs.nixlore.dev>
In-Reply-To: <232070.patch.b6910512a078@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev> <232070.patch.b6910512a078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#discussion_r1267866298
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
> @@ -8,27 +8,37 @@
>  , curl
>  , Security
>  , runCommand
> +, version ? "0.2.85"
>  }:
>  
> +let hashes = {
> +  "0.2.85" = {

0.2.87 is out
