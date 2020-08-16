From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 15:33:57 +0000
Message-ID: <93654.rc471126392@nixpkgs.nixlore.dev>
In-Reply-To: <93654.patch.6a71fd341dc4@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev> <93654.patch.6a71fd341dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#discussion_r471126392
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2021,6 +2021,8 @@ in
>  
>    jellyfin = callPackage ../servers/jellyfin { };
>  
> +  jellyfin_10_5 = callPackage ../servers/jellyfin/10.5.x.nix { }

```suggestion
  jellyfin_10_5 = callPackage ../servers/jellyfin/10.5.x.nix { };
```

:stuck_out_tongue:
