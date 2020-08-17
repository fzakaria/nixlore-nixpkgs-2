From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 06:32:04 +0000
Message-ID: <94442.rc471257407@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r471257407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/env.nix b/pkgs/build-support/build-fhs-userenv-bw/env.nix
> @@ -0,0 +1,167 @@
> [...]
> +    name = "${name}-usr-multi";
> +    paths = baseMultiPkgs ++ multiPaths;
> +    extraOutputsToInstall = [ "out" "lib" ] ++ extraOutputsToInstall;
> +    ignoreCollisions = true;
> +  };
> +
> +  # setup library paths only for the targeted architecture
> +  setupLibDirs_target = ''

```suggestion
  setupLibDirsTarget = ''
```
