From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 12 Jul 2023 20:17:42 +0000
Message-ID: <243094.rc1261682329@nixpkgs.nixlore.dev>
In-Reply-To: <243094.rc1261545641@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.rc1261545641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1261682329
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage/default.nix b/pkgs/servers/homepage/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    exec ${nodejs}/bin/node ${homepageServer}/server.js
> +  '';
> +
> +  version = homepageServer.version;
> +in
> +
> +symlinkJoin {
> +  inherit version;

Removed this and tidied up package a bit
