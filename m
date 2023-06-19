From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: Include patch to fix wayland/sway scale-issue
Date: Mon, 19 Jun 2023 14:29:57 +0000
Message-ID: <237987.rc1234143729@nixpkgs.nixlore.dev>
In-Reply-To: <237987.patch.ce6932ffba9f@nixpkgs.nixlore.dev>
References: <237987@nixpkgs.nixlore.dev> <237987.patch.ce6932ffba9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237987#discussion_r1234143729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -19,6 +20,14 @@ mkDerivation rec {
>      sha256 = "sha256-omyMN8d+g1uYsEw41KmpJCwOmVWLokEfbW19vIvG79w=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "10-fix-wayland.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/flameshot-org/flameshot/pull/3166.patch";

```suggestion
      url = "https://github.com/flameshot-org/flameshot/commit/5fea9144501f7024344d6f29c480b000b2dcd5a6.patch";
```
