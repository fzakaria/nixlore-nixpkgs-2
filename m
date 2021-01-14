From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.criticality-score: init at 1.0.7
Date: Thu, 14 Jan 2021 22:18:02 +0000
Message-ID: <108794.rc557734635@nixpkgs.nixlore.dev>
In-Reply-To: <108794.rc554100746@nixpkgs.nixlore.dev>
References: <108794@nixpkgs.nixlore.dev> <108794.rc554100746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108794#discussion_r557734635
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1426,6 +1426,8 @@ in {
>  
>    credstash = callPackage ../development/python-modules/credstash { };
>  
> +  criticality_score = callPackage ../development/python-modules/criticality_score { };

Thanks for the review. Updated PR.
