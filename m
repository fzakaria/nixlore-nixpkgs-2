From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatall: init at 1.54.83
Date: Mon, 06 Nov 2023 08:06:34 +0000
Message-ID: <254797.rc1382902740@nixpkgs.nixlore.dev>
In-Reply-To: <254797.patch.d97d10ed42c8@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev> <254797.patch.d97d10ed42c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797#discussion_r1382902740
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatall/package.nix b/pkgs/by-name/ch/chatall/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-pDuIoAsUEhwJ7TLpslE7VRhoXD3f0X5ipVjtrJmGwPI=";
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    icoutils
> +    makeWrapper

```suggestion
    makeWrapper
    jq
    moreutils # for sponge
```
