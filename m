From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-wenkai: 1.222 -> 1.245.1
Date: Sat, 15 Oct 2022 14:11:07 +0000
Message-ID: <192152.rc996311626@nixpkgs.nixlore.dev>
In-Reply-To: <192152.patch.703878418fd9@nixpkgs.nixlore.dev>
References: <192152@nixpkgs.nixlore.dev> <192152.patch.703878418fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192152#discussion_r996311626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lxgw-wenkai/default.nix b/pkgs/data/fonts/lxgw-wenkai/default.nix
> @@ -1,17 +1,22 @@
>  { lib, fetchzip }:
>  
> -let version = "1.222"; in
> +let
> +  version = "1.245.1";
> +in
>  fetchzip {
>    name = "lxgw-wenkai-${version}";

```suggestion
fetchzip rec {
  pname = "lxgw-wenkai";
  version = "1.245.1";
```
This should work since recently
