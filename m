From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt512: 5.12.7 -> 5.12.9
Date: Wed, 23 Dec 2020 18:22:45 +0000
Message-ID: <107483.rc548113387@nixpkgs.nixlore.dev>
In-Reply-To: <107483.patch.845a46087979@nixpkgs.nixlore.dev>
References: <107483@nixpkgs.nixlore.dev> <107483.patch.845a46087979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107483#discussion_r548113387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7348,6 +7349,7 @@ in
>  
>    sleuthkit = callPackage ../tools/system/sleuthkit {};
>  
> +  # Not updated upstream since 2018, doesn't support qt > 5.12

```suggestion
  # Not updated upstream since 2018, doesn't support qt newer than 5.12
```
