From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.1 -> unstable-2021-04-11
Date: Fri, 25 Jun 2021 13:44:08 +0000
Message-ID: <128070.rc658775083@nixpkgs.nixlore.dev>
In-Reply-To: <128070.patch.ba15b39851fc@nixpkgs.nixlore.dev>
References: <128070@nixpkgs.nixlore.dev> <128070.patch.ba15b39851fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128070#discussion_r658775083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
> @@ -1,21 +1,25 @@
> [...]
>  
>    doCheck = false;
>  
>    # Requires python-qt4 (feel free to get it working).
>    preFixup = ''rm "$out/bin/apt-offline-gui"'';
>  
> +  passthru.updateScript = unstableGitUpdater {
> +  url = "https://github.com/rickysarraf/apt-offline.git";

```suggestion
    url = "https://github.com/rickysarraf/apt-offline.git";
```
