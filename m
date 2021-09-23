From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Thu, 23 Sep 2021 14:26:42 +0000
Message-ID: <138940.rc714853403@nixpkgs.nixlore.dev>
In-Reply-To: <138940.patch.67797d00ce01@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev> <138940.patch.67797d00ce01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#discussion_r714853403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cambalache/default.nix b/pkgs/development/tools/cambalache/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    shared-mime-info # for update-mime-database
> +    wrapGAppsHook
> +  ];
> +
> +  pythonPath = [
> +    python3.pkgs.pygobject3
> +    python3.pkgs.lxml
> +  ];

```suggestion
  pythonPath = with python3.pkgs; [
    pygobject3
    lxml
  ];
```
