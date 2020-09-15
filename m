From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:02:41 +0000
Message-ID: <98044.rc488740274@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488718571@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488718571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488740274
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Password manager for GNOME which makes use of the KeePass v.4 format";
> +    homepage = "https://gitlab.gnome.org/World/PasswordSafe";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with stdenv.lib.maintainers; [ mvnetbiz ];

:eyes: IDK how I missed that, thanks!
