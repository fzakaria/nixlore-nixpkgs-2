From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Sat, 01 Jul 2023 23:50:30 +0000
Message-ID: <240990.rc1249011206@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1249011206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/share/sddm/themes
> +    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
> +  '';
> +
> +  src = fetchFromGitHub {
> +    owner = "catppuccin";
> +    repo = "sddm";
> +    # Main @ bde6932

```suggestion
```
