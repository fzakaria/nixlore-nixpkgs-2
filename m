From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 10:55:33 +0000
Message-ID: <116283.rc593880983@nixpkgs.nixlore.dev>
In-Reply-To: <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593880983
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9291,6 +9296,8 @@ in
>  
>    xml2 = callPackage ../tools/text/xml/xml2 { };
>  
> +  xmldiff = python3Packages.callPackage ../tools/text/xml/xmldiff { };

same here
