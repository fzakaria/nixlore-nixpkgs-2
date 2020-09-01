From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Tue, 01 Sep 2020 11:18:15 +0000
Message-ID: <96871.rc481062443@nixpkgs.nixlore.dev>
In-Reply-To: <96871.rc480429925@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.rc480429925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r481062443
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10401,8 +10401,8 @@ in
>    aws-adfs = with python3Packages; toPythonApplication aws-adfs;
>  
>    inherit (callPackages ../development/tools/electron { })
> -    electron_3 electron_4 electron_5 electron_6 electron_7 electron_8 electron_9;
> -  electron = electron_9;
> +    electron_3 electron_4 electron_5 electron_6 electron_7 electron_8 electron_9 electron_10;
> +  electron = electron_10;

Not sure what exactly do you mean, can you please advise with a diff? Moreover I don't have time to figure this out right now unfortunately.
