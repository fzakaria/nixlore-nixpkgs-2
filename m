From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Tue, 20 Apr 2021 17:04:16 +0000
Message-ID: <119895.rc616878448@nixpkgs.nixlore.dev>
In-Reply-To: <119895.patch.a404f5ed637f@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.patch.a404f5ed637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r616878448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23946,6 +23946,8 @@ in
>        canonicaljson;
>    };
>  
> +  matrix-commander = callPackage ../applications/networking/instant-messengers/matrix-commander {};

```suggestion
  matrix-commander = callPackage ../applications/networking/instant-messengers/matrix-commander { };
```
