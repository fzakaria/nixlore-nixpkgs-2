From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: init at unstable-2023-08-08
Date: Wed, 20 Sep 2023 12:25:34 +0000
Message-ID: <255808.rc1331552421@nixpkgs.nixlore.dev>
In-Reply-To: <255808.patch.6518ca2f6e57@nixpkgs.nixlore.dev>
References: <255808@nixpkgs.nixlore.dev> <255808.patch.6518ca2f6e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255808#discussion_r1331552421
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +         (catppuccin-sddm { flavor = "mocha"; themeConfig = { Font = "Some Other Font"; FontSize = 10; ClockEnabled = "false"; }; })
> +       ];
> +
> +       services.xserver.displayManager.sddm.theme = "catppuccin-mocha";
> +       ```
> +    '';
> +  };
> +}

```suggestion
})
```
