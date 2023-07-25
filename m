From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Tue, 25 Jul 2023 12:22:14 +0000
Message-ID: <236041.rc1273449284@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1273449284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
> @@ -1,12 +1,12 @@
> [...]
> +    wcm = callPackage ./wcm.nix { };
>      wf-shell = callPackage ./wf-shell.nix { };
> -  };
> -in
> -self
> +  }
> +)
> +

```suggestion
```
