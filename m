From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 14:35:08 +0000
Message-ID: <180192.rc913872948@nixpkgs.nixlore.dev>
In-Reply-To: <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev> <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#discussion_r913872948
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 ./hyprpaper $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hyprwm/hyprpaper";
> +    description = "A blazing fast wayland wallpaper utility.";

https://github.com/NixOS/nixpkgs/blob/74499b178ebfbec52639f4aae4b5543df7bf27b2/CONTRIBUTING.md#submitting-changes
```suggestion
    description = "A blazing fast wayland wallpaper utility";
```
