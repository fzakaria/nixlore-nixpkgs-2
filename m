From: "qoelet" <qoelet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plr: init at 8.4.1
Date: Sun, 31 Jan 2021 04:47:45 +0000
Message-ID: <91155.rc567365160@nixpkgs.nixlore.dev>
In-Reply-To: <91155.rc559758869@nixpkgs.nixlore.dev>
References: <91155@nixpkgs.nixlore.dev> <91155.rc559758869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91155#discussion_r567365160
X-GitHub-Login: qoelet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "PL/R - R Procedural Language for PostgreSQL";
> +    homepage = "https://github.com/postgres-plr/plr";
> +    maintainers = with maintainers; [ qoelet ];
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.gpl2;

Amended to Only, thanks.
