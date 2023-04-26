From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 18:55:03 +0000
Message-ID: <202935.rc1178272871@nixpkgs.nixlore.dev>
In-Reply-To: <202935.patch.58291dd04b7d@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.patch.58291dd04b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178272871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11546,6 +11552,8 @@ self: super: with self; {
>  
>    tailscale = callPackage ../development/python-modules/tailscale { };
>  
> +  TakeTheTime = callPackage ../development/python-modules/TakeTheTime { };

```suggestion
  takethetime = callPackage ../development/python-modules/takethetime { };
```
