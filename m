From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Tue, 24 Nov 2020 01:19:03 +0000
Message-ID: <99016.rc529100653@nixpkgs.nixlore.dev>
In-Reply-To: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r529100653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/photoprism/photoprism";
> +    description = "Personal Photo Management powered by Go and Google TensorFlow ";
> +    platforms = platforms.linux;
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ ];

Please add yourself as a maintainer.
