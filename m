From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: init at 1.21.0
Date: Sun, 20 Aug 2023 13:52:35 +0000
Message-ID: <250345.rc1299381294@nixpkgs.nixlore.dev>
In-Reply-To: <250345.patch.0a8a8f37fd05@nixpkgs.nixlore.dev>
References: <250345@nixpkgs.nixlore.dev> <250345.patch.0a8a8f37fd05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250345#discussion_r1299381294
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25799,9 +25799,9 @@ with pkgs;
>    ### DEVELOPMENT / GO
>  
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_20;
> -  buildGoModule = buildGo120Module;
> -  buildGoPackage = buildGo120Package;
> +  go = go_1_21;

We wait usual wait until 1.21.1 before bumping the default version.
