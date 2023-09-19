From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: init at unstable-2023-08-08
Date: Tue, 19 Sep 2023 20:58:42 +0000
Message-ID: <255808.rc1330694654@nixpkgs.nixlore.dev>
In-Reply-To: <255808.patch.6518ca2f6e57@nixpkgs.nixlore.dev>
References: <255808@nixpkgs.nixlore.dev> <255808.patch.6518ca2f6e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255808#discussion_r1330694654
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  meta = with lib; {
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ gigglesquid ];
> +    platforms = platforms.linux;
> +    homepage = "https://github.com/catppuccin/sddm";
> +    description = "Soothing pastel theme for SDDM";
> +     longDescription = ''
> +       Installs the Latte, Frappé, Macchiato, and Mocha variants, icluding dependencies via propagated-user-env-packages.

```suggestion
       Installs the Latte, Frappé, Macchiato, and Mocha variants, including dependencies via propagated-user-env-packages.
```
