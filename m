From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackages: Fix postPatch phase.
Date: Thu, 07 Jan 2021 16:37:41 +0000
Message-ID: <89531.rc553443105@nixpkgs.nixlore.dev>
In-Reply-To: <89531.patch.3175169a63c4@nixpkgs.nixlore.dev>
References: <89531@nixpkgs.nixlore.dev> <89531.patch.3175169a63c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89531#discussion_r553443105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -72,6 +72,7 @@ let
>    # inputs do not cause us to find the wrong `diff`.
>    diff = "${diffutils}/bin/diff";
>  
> +  userPostPatch = args.postPatch or "";

```suggestion
```
