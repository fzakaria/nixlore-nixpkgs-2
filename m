From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Fri, 29 Jul 2022 17:11:13 +0000
Message-ID: <183717.rc933469183@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933447109@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933447109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933469183
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +                FROM groups \
> +                WHERE gid='%1$u' \
> +                LIMIT 1
> +              '';
> +              description = ''
> +                SQL query for the <link
> +                xlink:href="https://man7.org/linux/man-pages/man3/getgrgid.3.html">getgrgid</link>
> +                syscall.

done.
