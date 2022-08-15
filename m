From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Mon, 15 Aug 2022 12:04:47 +0000
Message-ID: <176955.rc945660409@nixpkgs.nixlore.dev>
In-Reply-To: <176955.patch.7b25ce4f793a@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.patch.7b25ce4f793a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r945660409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/darkplaces/default.nix b/pkgs/games/darkplaces/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "darkplaces";
> +    rev = "f16954a9d40168253ac5d9890dabcf7dbd266cd9";
> +    hash = "sha256-5KsUcgHbuzFUE6LcclqI8VPSFbXZzBnxzOBB9Kf8krI=";
> +  };
> +
> +  buildInputs = [
> +    zlib
> +    libjpeg

```suggestion
    libjpeg
    libvorbis
```
