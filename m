From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains-ng: init at 4.15
Date: Wed, 15 Sep 2021 00:51:58 +0000
Message-ID: <137541.rc708757118@nixpkgs.nixlore.dev>
In-Reply-To: <137541.patch.f67b21b07f8f@nixpkgs.nixlore.dev>
References: <137541@nixpkgs.nixlore.dev> <137541.patch.f67b21b07f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137541#discussion_r708757118
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A preloader which hooks calls to sockets in dynamically linked programs and redirects it through one or more socks/http proxies";
> +    homepage = "https://github.com/rofl0r/proxychains-ng";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ zenithal ];
> +    platforms = platforms.linux;

Is it possible to change this to `platforms.unix`?
