From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sun, 17 Apr 2022 18:03:06 +0000
Message-ID: <104457.rc851786810@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc825234879@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc825234879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r851786810
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -22,53 +77,90 @@ in
> [...]
> +  };
> +
>    meta = with lib; {
>      homepage = "https://public-inbox.org/";
>      license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ qyliss ];
> +    maintainers = with maintainers; [ julm qyliss ];
>      platforms = platforms.all;

thanks, I've limited to the `linux` platform.
