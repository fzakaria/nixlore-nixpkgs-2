From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zombietrackergps: init at 1.01
Date: Sat, 10 Oct 2020 17:04:10 +0000
Message-ID: <98689.rc502810631@nixpkgs.nixlore.dev>
In-Reply-To: <98689.patch.40cf550bfb60@nixpkgs.nixlore.dev>
References: <98689@nixpkgs.nixlore.dev> <98689.patch.40cf550bfb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98689#discussion_r502810631
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ldutils/default.nix b/pkgs/development/libraries/ldutils/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  LDUTILS_LIB=placeholder "out";
> +  LDUTILS_INCLUDE=placeholder "out";
> +
> +  meta = with lib; {
> +    description = "Headers and link library for other ldutils projects";
> +    homepage = "https://gitlab.com/ldutils-projects/ldutils";

https://www.zombietrackergps.net/ztgps/
