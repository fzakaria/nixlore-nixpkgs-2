From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Sun, 06 Feb 2022 23:56:48 +0000
Message-ID: <157921.rc800251895@nixpkgs.nixlore.dev>
In-Reply-To: <157921.patch.21b809d3d2ee@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev> <157921.patch.21b809d3d2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#discussion_r800251895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    itch-setup
> +    libnotify
> +    nss
> +    gtk3
> +  ];
> +

```suggestion
```
This shouldn't be required.
