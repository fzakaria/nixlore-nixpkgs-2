From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: remove no-op and default compilation flags
Date: Sun, 26 Mar 2023 23:34:05 +0000
Message-ID: <222428.rc1148673446@nixpkgs.nixlore.dev>
In-Reply-To: <222428.patch.84aee5190289@nixpkgs.nixlore.dev>
References: <222428@nixpkgs.nixlore.dev> <222428.patch.84aee5190289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222428#discussion_r1148673446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29761,7 +29761,7 @@ with pkgs;
>    fontpreview = callPackage ../applications/misc/fontpreview { };
>  
>    fossil = callPackage ../applications/version-management/fossil {
> -    sqlite = sqlite.override { enableDeserialize = true; };
> +    sqlite = sqlite.override { enableRecommended = false; };
>    };

```suggestion
  fossil = callPackage ../applications/version-management/fossil { };
```
