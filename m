From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorestic: init at 1.2.0
Date: Sat, 18 Sep 2021 02:36:41 +0000
Message-ID: <138350.rc711427898@nixpkgs.nixlore.dev>
In-Reply-To: <138350.rc711426127@nixpkgs.nixlore.dev>
References: <138350@nixpkgs.nixlore.dev> <138350.rc711426127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138350#discussion_r711427898
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "High level CLI utility for restic";
> +    homepage = "https://github.com/cupcakearmy/autorestic";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ renesat ];
> +    platforms = platforms.linux ++ platforms.darwin;

I do not add FreeBSD because in package repo install script using only Linux and Darwin and in restic package usings this platforms.
