From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workstyle: 0.2.1 -> unstable-2021-05-09
Date: Mon, 05 Jul 2021 18:28:39 +0000
Message-ID: <121628.rc664082964@nixpkgs.nixlore.dev>
In-Reply-To: <121628.patch.9c64ca691217@nixpkgs.nixlore.dev>
References: <121628@nixpkgs.nixlore.dev> <121628.patch.9c64ca691217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121628#discussion_r664082964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
> @@ -5,7 +5,7 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "workstyle";
> -  version = "0.2.1";
> +  version = "0.2.1-p0";

```suggestion
  version = "0.2.1";
```
We don't do such things.
