From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sv-ttk: init at 2.4.5
Date: Sat, 03 Jun 2023 18:49:03 +0000
Message-ID: <235803.rc1215723233@nixpkgs.nixlore.dev>
In-Reply-To: <235803.patch.2ca1c7cd5434@nixpkgs.nixlore.dev>
References: <235803@nixpkgs.nixlore.dev> <235803.patch.2ca1c7cd5434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235803#discussion_r1215723233
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sv-ttk/default.nix b/pkgs/development/python-modules/sv-ttk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit version;
> +    pname = "sv_ttk";
> +    hash = "sha256-ysRhRxrml+wmluH8F5AE7vZYXrTNUg5ZzI+26jwpOpc=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A gorgeous theme for Tkinter/ttk, based on the Sun Valley visual style";
> +    homepage = "https://github.com/rdbende/Sun-Valley-ttk-theme";

Tools (e.g., `nix-update`) can add additional details to the commit message if `changelog` is present.

```suggestion
    homepage = "https://github.com/rdbende/Sun-Valley-ttk-theme";
    changelog = "https://github.com/rdbende/Sun-Valley-ttk-theme/releases/tag/v${version}";
```
