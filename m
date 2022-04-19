From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:52:48 +0000
Message-ID: <169296.rc853434312@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853434312
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20060,6 +20060,20 @@ with pkgs;
>        inherit darwin;
>      });
>  
> +  qt63 = recurseIntoAttrs (makeOverridable

The Qt project no longer makes LTS releases, so there should never be more than one version of Qt 6 in Nixpkgs:

```suggestion
  qt6 = recurseIntoAttrs (makeOverridable
```
