From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: use electron 24
Date: Tue, 23 May 2023 00:11:10 +0000
Message-ID: <233514.rc1201327400@nixpkgs.nixlore.dev>
In-Reply-To: <233514.patch.f96976d58537@nixpkgs.nixlore.dev>
References: <233514@nixpkgs.nixlore.dev> <233514.patch.f96976d58537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233514#discussion_r1201327400
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19401,7 +19401,9 @@ with pkgs;
>  
>    todoist = callPackage ../applications/misc/todoist { };
>  
> -  todoist-electron = callPackage ../applications/misc/todoist-electron { };
> +  todoist-electron = callPackage ../applications/misc/todoist-electron {
> +    electron = electron_24;
> +  };

```suggestion
  todoist-electron = callPackage ../applications/misc/todoist-electron { };
```

I'm wondering, should this be unpinned and let it use whatever electron defaults to?
