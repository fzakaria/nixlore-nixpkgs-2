From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: remove trailing spaces
Date: Tue, 19 Jan 2021 07:50:42 +0000
Message-ID: <109911.rc559972200@nixpkgs.nixlore.dev>
In-Reply-To: <109911.patch.7d41e42904b0@nixpkgs.nixlore.dev>
References: <109911@nixpkgs.nixlore.dev> <109911.patch.7d41e42904b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109911#discussion_r559972200
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
> @@ -1,72 +1,72 @@
> [...]
> +  accessSection = "
> +    access {
> +      ${allow}
> +      ${deny}
> +    }
> +  ";
> +  installPhase = ''
> +    mkdir -p $out/share/dictd

Recommend indenting installPhase body by a few spaces.
