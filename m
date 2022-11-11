From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itd: init at 0.0.9
Date: Fri, 11 Nov 2022 07:15:54 +0000
Message-ID: <200093.rc1019912305@nixpkgs.nixlore.dev>
In-Reply-To: <200093.rc1016945238@nixpkgs.nixlore.dev>
References: <200093@nixpkgs.nixlore.dev> <200093.rc1016945238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200093#discussion_r1019912305
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/itd/default.nix b/pkgs/applications/misc/itd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    echo r${version} > version.txt
> +  '';
> +
> +  subPackages = [
> +    "."
> +    "cmd/itctl"
> +  ];
> +

I added that, might indeed be useful
