From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: init at 3.1.0
Date: Sun, 24 Jan 2021 00:54:32 +0000
Message-ID: <110642.rc563219329@nixpkgs.nixlore.dev>
In-Reply-To: <110642.patch.ed4a34a945ba@nixpkgs.nixlore.dev>
References: <110642@nixpkgs.nixlore.dev> <110642.patch.ed4a34a945ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110642#discussion_r563219329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29702,4 +29702,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  zydis = callPackage ../development/libraries/zydis {};

Please add it into a fitting category.

```suggestion
  zydis = callPackage ../development/libraries/zydis { };
```
