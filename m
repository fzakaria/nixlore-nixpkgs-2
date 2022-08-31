From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Wed, 31 Aug 2022 15:11:04 +0000
Message-ID: <188994.rc959709577@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc959050926@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc959050926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r959709577
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayest-workstyle.nix b/pkgs/applications/window-managers/sway/swayest-workstyle.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-LciTrYbmJV0y0H6QH88vTBXbDdDSx6FQtO4J/CFLjtY=";
> +  };
> +
> +  cargoSha256 = "sha256-34Ij3Hd1JI6d1vhv1XomFc9SFoB/6pbS39upLk+NeQM=";
> +
> +  doCheck = false; # No tests
> +
> +  meta = with lib; {

Addressed by latest rev which has this:
https://github.com/NixOS/nixpkgs/compare/8eb5b59515647e40cbddea5e1f88070511cf36a3..c7314009b3c556ea132c3046930ac5b4ac523a5f
Let me know if you see anything else. Thanks!
