From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Tue, 16 Feb 2021 11:09:48 +0000
Message-ID: <113228.rc576740889@nixpkgs.nixlore.dev>
In-Reply-To: <113228.rc576588274@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.rc576588274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r576740889
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linux logging program for amateur radio operators";
> +    homepage = "https://www.cqrlog.com/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = lib.platforms.linux;

Fixed.
