From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Sun, 26 Mar 2023 14:25:32 +0000
Message-ID: <222232.rc1148567784@nixpkgs.nixlore.dev>
In-Reply-To: <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev> <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#discussion_r1148567784
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aichat/default.nix b/pkgs/tools/misc/aichat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sigoden";
> +    repo = "aichat";
> +    rev = "v0.8.0";
> +    sha256 = "sha256-E/QslRDeifFHlHUELv9rYHjfCAB1yXXiXlWOyPNkfps=";
> +  };
> +
> +  cargoSha256 = "sha256-7TTHBeZ68G6k5eHBL1zDGsYiTyx27fBbN7Rl9AiZTng=";

```suggestion
  cargoHash = "sha256-7TTHBeZ68G6k5eHBL1zDGsYiTyx27fBbN7Rl9AiZTng=";
```
