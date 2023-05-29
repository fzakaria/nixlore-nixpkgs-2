From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: unstable-2023-04-21 -> unstable-2023-05-19
Date: Mon, 29 May 2023 07:53:47 +0000
Message-ID: <234673.rc1209030372@nixpkgs.nixlore.dev>
In-Reply-To: <234673.patch.6e540becc9aa@nixpkgs.nixlore.dev>
References: <234673@nixpkgs.nixlore.dev> <234673.patch.6e540becc9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234673#discussion_r1209030372
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -7,13 +7,13 @@
>  
>  nimPackages.buildNimPackage rec {
>    pname = "nitter";
> -  version = "unstable-2023-04-21";
> +  version = "unstable-2023-05-19";

```suggestion
  version = "unstable-2023-05-20";
```
(according to https://github.com/zedeus/nitter/commit/e3b3b38a2d43a83b5fc2239ab41e864ee686fb2f)
