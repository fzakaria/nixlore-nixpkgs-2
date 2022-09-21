From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add readstat and pyreadstat
Date: Wed, 21 Sep 2022 19:25:07 +0000
Message-ID: <192277.rc976909069@nixpkgs.nixlore.dev>
In-Reply-To: <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
References: <192277@nixpkgs.nixlore.dev> <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192277#discussion_r976909069
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10510,6 +10510,8 @@ with pkgs;
>  
>    read-edid = callPackage ../os-specific/linux/read-edid { };
>  
> +  readstat = callPackages ../applications/science/math/readstat { };

```suggestion
  readstat = callPackage ../applications/science/math/readstat { };
```
