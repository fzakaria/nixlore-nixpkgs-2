From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:01:07 +0000
Message-ID: <207183.rc1058969872@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058969872
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-stdlib.nix b/pkgs/development/compilers/sac2c/sac2c-stdlib.nix
> @@ -0,0 +1,82 @@
> [...]
> +    "-DIS_RELEASE=TRUE"
> +  ];
> +
> +  meta = with lib; {
> +    description = "The standard library for the Single-Assignment C programming language";
> +    homepage = "http://www.sac-home.org/";
> +    maintainers = with maintainers; [ rowanG077 ];
> +    platforms   = platforms.all;

Ditto POSIX
