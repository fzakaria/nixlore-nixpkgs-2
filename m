From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Tue, 31 May 2022 20:18:02 +0000
Message-ID: <174956.rc886094335@nixpkgs.nixlore.dev>
In-Reply-To: <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r886094335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Experimental Logitech force feedback module for Linux";
> +    homepage = "https://github.com/berarma/new-lg4ff";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ matthiasbenaets ];
> +    platforms = platforms.linux;

Last comment: This does not compile on aarch64. We should mark it broken for that.
