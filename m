From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Thu, 09 Nov 2023 07:42:04 +0000
Message-ID: <251397.rc1387598476@nixpkgs.nixlore.dev>
In-Reply-To: <251397.rc1387593060@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev> <251397.rc1387593060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#discussion_r1387598476
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
> @@ -22,20 +22,20 @@ let
>      hash = product.hash;
>    };
>  
> -  pname = "burpsuite";
> +  name = "burpsuite-${version}";

i... don't know actually. both of my local copies have the 'correct' version. i guess i rebased wrong somehow? force pushing shortly.
