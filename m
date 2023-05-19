From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Fri, 19 May 2023 06:59:48 +0000
Message-ID: <232557.rc1198614920@nixpkgs.nixlore.dev>
In-Reply-To: <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1198614920
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "hikari";
> +  version = "2.0.0.dev119";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;
> +    sha256 = "sha256-4uMY0NZaLxl52Wl471xQ6JqWWVW5QzMOyrXeVaZltfo=";

```suggestion
    hash = "sha256-4uMY0NZaLxl52Wl471xQ6JqWWVW5QzMOyrXeVaZltfo=";
```
