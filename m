From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Tue, 24 Nov 2020 08:57:49 +0000
Message-ID: <99016.rc529306181@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc529100653@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc529100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r529306181
X-GitHub-Login: andir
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

Feel free to add me as well. I'm using this actively and wouldn't mind having a look at this every now and then.
