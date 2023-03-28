From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Tue, 28 Mar 2023 14:38:54 +0000
Message-ID: <222232.rc1150729793@nixpkgs.nixlore.dev>
In-Reply-To: <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev> <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#discussion_r1150729793
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aichat/default.nix b/pkgs/tools/misc/aichat/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-E/QslRDeifFHlHUELv9rYHjfCAB1yXXiXlWOyPNkfps=";
> +  };
> +
> +  cargoHash = "sha256-7TTHBeZ68G6k5eHBL1zDGsYiTyx27fBbN7Rl9AiZTng=";
> +
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +  ];

```suggestion
  nativeBuildInputs = [
    pkg-config
  ];
```
