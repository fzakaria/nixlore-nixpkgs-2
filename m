From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: init at 0.7.2
Date: Thu, 30 Jul 2020 12:31:05 +0000
Message-ID: <94225.rc462961445@nixpkgs.nixlore.dev>
In-Reply-To: <94225.rc462955868@nixpkgs.nixlore.dev>
References: <94225@nixpkgs.nixlore.dev> <94225.rc462955868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94225#discussion_r462961445
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  postInstall = ''
> +    mkdir -p ''${!outputDevman}/share/man
> +    mv ''${!outputMan}/share/man/man3 ''${!outputDevman}/share/man/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://kristaps.bsd.lv/lowdown/";
> +    description = "simple markdown translator";

Fixed, thanks.
