From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:47:37 +0000
Message-ID: <108366.rc607377533@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.8232b29f522c@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.8232b29f522c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607377533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12465,6 +12467,7 @@ in
>  
>    abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
>  
> +  accountsservice_0642 = callPackage ../development/libraries/accountsservice/0.6.42.nix { };

```suggestion
  accountsservice_0_6 = callPackage ../development/libraries/accountsservice/0.6.nix { };
```
