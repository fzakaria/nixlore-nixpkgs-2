From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 23:37:02 +0000
Message-ID: <158534.rc808544731@nixpkgs.nixlore.dev>
In-Reply-To: <158534.patch.f609108c871c@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.patch.f609108c871c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r808544731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "LunarG Vulkan loader";
>      homepage    = "https://www.lunarg.com";
> -    platforms   = platforms.linux;
> +    platforms   = platforms.linux ++ platforms.darwin;

```suggestion
    platforms   = platforms.unix;
```
