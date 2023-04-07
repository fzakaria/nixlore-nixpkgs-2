From: "MaskedBelgian" <MaskedBelgian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Fri, 07 Apr 2023 05:56:46 +0000
Message-ID: <216937.rc1160456217@nixpkgs.nixlore.dev>
In-Reply-To: <216937.rc1160342538@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.rc1160342538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160456217
X-GitHub-Login: MaskedBelgian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6493,6 +6493,8 @@ with pkgs;
>  
>    ddrutility = callPackage ../tools/system/ddrutility { };
>  
> +  deepl = python3Packages.callPackage ../development/python-modules/deepl { };

no you're right.
Thanks for the help!
