From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 18:38:12 +0000
Message-ID: <89118.rc432042260@nixpkgs.nixlore.dev>
In-Reply-To: <89118.rc432041683@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev> <89118.rc432041683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#discussion_r432042260
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/linux-notification-center/default.nix b/pkgs/applications/misc/linux-notification-center/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "A notification daemon/center for linux";
> +    homepage = https://github.com/phuhl/linux_notification_center;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.pacman99 ];
> +    platforms = platforms.linux;
> +  };
> +}

Well the highlighting looks like crap :unamused:
