From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 12 Mar 2022 02:55:19 +0000
Message-ID: <104457.rc825234879@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r825234879
X-GitHub-Login: infinisil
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

Ohh, actually one last thing: In CI we can see that it fails on aarch64-darwin. We should make sure that platform is not marked as supported
