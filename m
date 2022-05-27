From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Fri, 27 May 2022 16:09:13 +0000
Message-ID: <173794.rc883753778@nixpkgs.nixlore.dev>
In-Reply-To: <173794.rc883615520@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev> <173794.rc883615520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#discussion_r883753778
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -23,18 +25,24 @@ mkDerivation {
> [...]
>  
>    ];
>    outputs = [ "out" "dev" ];
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +

You're right. It's just one python file. Fixing and (force) pushing ;-)
