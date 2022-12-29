From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 13:52:57 +0000
Message-ID: <207183.rc1058965657@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058965657
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/default.nix b/pkgs/development/compilers/sac2c/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The compiler (sac2c) and StdLib of the Single-Assignment C programming language";
> +    homepage = "http://www.sac-home.org/";
> +    license = ./LICENSE.txt;
> +    maintainers = with maintainers; [ rowanG077 ];
> +    platforms   = platforms.all;

Not sure how this field works, but we strictly can only run on platforms that support POSIX...
