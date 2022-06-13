From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Mon, 13 Jun 2022 13:04:09 +0000
Message-ID: <176812.rc895692334@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r895692334
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  vendorSha256 = "sha256-Fpl5i+qMvJ/CDh8X0gps9C/BxF7/Uvln+3DpVOXE0WQ=";
> +
> +  meta = with lib; {
> +    description = "Fast, configurable, extensible, flexible, and beautiful linter for Go.";

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes

```suggestion
    description = "Fast, configurable, extensible, flexible, and beautiful linter for Go";
```
