From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] itch: init at version v1.24.0
Date: Fri, 22 Jan 2021 08:42:58 +0000
Message-ID: <110012.rc562471824@nixpkgs.nixlore.dev>
In-Reply-To: <110012.patch.51447ccd9985@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev> <110012.patch.51447ccd9985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012#discussion_r562471824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26459,6 +26459,8 @@ in
>    # used as base package for iortcw forks
>    iortcw_sp = callPackage ../games/iortcw/sp.nix { };
>  
> +  itch = callPackage ../games/itch/default.nix {  };

```suggestion
  itch = callPackage ../games/itch/default.nix { };
```
