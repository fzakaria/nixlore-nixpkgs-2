From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Sun, 12 Nov 2023 17:08:20 +0000
Message-ID: <258995.rc1390447852@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1390447852
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      repo = "oreo-cursors";
> +      # At the time of writing, there are no version tags. The author will add them starting with the next version release.
> +      # Using the latest commit instead.
> +      rev = "9133204d60ca2c54be0df03b836968a1deac6b20";
> +      hash = "sha256-6oTyOQK7mkr+jWYbPNBlJ4BpT815lNJvsJjzdTmj+68=";
> +    };
> +
> +    nativeBuildInputs = with pkgs; [ruby inkscape xorg.xcursorgen];

```suggestion
    nativeBuildInputs = [ ruby inkscape xorg.xcursorgen ];
```
