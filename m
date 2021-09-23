From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: init at 2.2.0
Date: Thu, 23 Sep 2021 07:50:41 +0000
Message-ID: <138975.rc714550566@nixpkgs.nixlore.dev>
In-Reply-To: <138975.rc714300615@nixpkgs.nixlore.dev>
References: <138975@nixpkgs.nixlore.dev> <138975.rc714300615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138975#discussion_r714550566
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sydbox/default.nix b/pkgs/os-specific/linux/sydbox/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://sydbox.exherbo.org/";
> +    description = "seccomp-based application sandbox";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ mvs ];

why do you think this is a good idea? lib is already in scope for meta.
