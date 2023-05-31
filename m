From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.canary: 2022.3.1.12 -> 2023.1.1.1
Date: Wed, 31 May 2023 08:59:14 +0000
Message-ID: <228710.rc1211326498@nixpkgs.nixlore.dev>
In-Reply-To: <228710.patch.046a30482081@nixpkgs.nixlore.dev>
References: <228710@nixpkgs.nixlore.dev> <228710.patch.046a30482081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228710#discussion_r1211326498
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
> @@ -17,7 +17,10 @@ let
>      version = "2022.3.1.12"; # "Android Studio Giraffe (2022.3.1) Beta 1"
>      sha256Hash = "sha256-Wy5iifscL1Ko7ZInx/uAvyJyM4cS6LfTYWxdJbZk6po=";
>    };
> -  latestVersion = betaVersion;
> +  latestVersion = {
> +    version = "2023.1.1.1"; # "Android Studio Hedgehog (2023.1.1) Canary 1"

2023.1.1.6 is available
