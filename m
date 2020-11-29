From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twtxt: init at 0.1.0
Date: Sun, 29 Nov 2020 22:32:42 +0000
Message-ID: <105378.rc532278770@nixpkgs.nixlore.dev>
In-Reply-To: <105378.rc532236845@nixpkgs.nixlore.dev>
References: <105378@nixpkgs.nixlore.dev> <105378.rc532236845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105378#discussion_r532278770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twtxt/default.nix b/pkgs/applications/networking/twtxt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Self-hosted, Twitter-like decentralised microblogging platform";
> +    homepage = "https://github.com/jointwt/twtxt";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ siraben ];
> +    platforms = platforms.unix;

Please remove this.
