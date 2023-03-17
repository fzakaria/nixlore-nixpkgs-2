From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Fri, 17 Mar 2023 12:38:05 +0000
Message-ID: <220853.rc1140182645@nixpkgs.nixlore.dev>
In-Reply-To: <220853@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1140182645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wine-nine-standalone/default.nix b/pkgs/misc/wine-nine-standalone/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  # Until and unless upstream issue 150 is resolved,
> +  # this setup script is preferable.
> +  # When that gets fixed, WINEDLLPATH could be used instead.
> +  # https://github.com/iXit/wine-nine-standalone/issues/150

```suggestion
  # Until and unless upstream issue https://github.com/iXit/wine-nine-standalone/issues/150
  # is resolved, this setup script is preferable.
  # When that gets fixed, WINEDLLPATH could be used instead.
```
