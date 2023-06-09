From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Fri, 09 Jun 2023 12:41:17 +0000
Message-ID: <236761.rc1224249500@nixpkgs.nixlore.dev>
In-Reply-To: <236761.rc1223853444@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.rc1223853444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1224249500
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  dontUseSetuptoolsCheck = true; # doesn't halt
> +
> +  meta = with lib; {
> +    homepage = "https://gitea.alexisvl.rocks/alexisvl/lerpn";
> +    description = "Curses RPN calculator written in straight Python";
> +    maintainers = with maintainers; [ ckie ];
> +    license = licenses.gpl3;

ah, missed that.
