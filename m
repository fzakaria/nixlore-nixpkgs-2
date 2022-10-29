From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanctl: init at 0.6.4
Date: Sat, 29 Oct 2022 13:44:27 +0000
Message-ID: <198350.rc1008703106@nixpkgs.nixlore.dev>
In-Reply-To: <198350.patch.4b22cf45b48d@nixpkgs.nixlore.dev>
References: <198350@nixpkgs.nixlore.dev> <198350.patch.4b22cf45b48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198350#discussion_r1008703106
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fanctl/default.nix b/pkgs/os-specific/linux/fanctl/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "fbb440c520630dff57a8d9923fc0c70ea549caa5";
> +    sha256 = "sha256-XmawybmqRJ9Lj6ii8TZBFwqdQZVp0pOLN4xiSLkU/bw=";
> +  };
> +
> +  cargoSha256 = "sha256-tj00DXQEqC/8+3uzTMWcph+1fNTTVZLSJbV/5lLFkFs=";
> +
> +  meta = with lib; {
> +    description = "a replacement for fancontrol with more fine-grained control interface in its config file";

```suggestion
    description = "Replacement for fancontrol with more fine-grained control interface in its config file";
```
