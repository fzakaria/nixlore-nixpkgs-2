From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neofetch: update old nixos logo
Date: Thu, 19 May 2022 09:32:32 +0000
Message-ID: <173426.rc876836682@nixpkgs.nixlore.dev>
In-Reply-To: <173426.patch.db4a8eaaadcb@nixpkgs.nixlore.dev>
References: <173426@nixpkgs.nixlore.dev> <173426.patch.db4a8eaaadcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173426#discussion_r876836682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -19,8 +19,15 @@ stdenvNoCC.mkDerivation rec {
>        sha256 = "1fapdg9z79f0j3vw7fgi72b54aw4brn42bjsj48brbvg3ixsciph";
>        name = "avoid_overwriting_gio_extra_modules_env_var.patch";
>      })
> +    (fetchpatch {

```suggestion
    # https://github.com/dylanaraps/neofetch/pull/2114
    (fetchpatch {
```
