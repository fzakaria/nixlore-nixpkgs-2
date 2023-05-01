From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add package option
Date: Mon, 01 May 2023 02:06:08 +0000
Message-ID: <229209.rc1181348950@nixpkgs.nixlore.dev>
In-Reply-To: <229209.patch.1c3c2c820321@nixpkgs.nixlore.dev>
References: <229209@nixpkgs.nixlore.dev> <229209.patch.1c3c2c820321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229209#discussion_r1181348950
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -11,6 +11,8 @@ in {
>  
>        enable = mkEnableOption (lib.mdDoc "Navidrome music server");
>  
> +      package = mkPackageOptionMD "navidrome";

```suggestion
      package = mkPackageOptionMD pkgs "navidrome" { };
```
