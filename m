From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Tue, 20 Jun 2023 10:44:15 +0000
Message-ID: <238657.rc1235081500@nixpkgs.nixlore.dev>
In-Reply-To: <238657.rc1234680373@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.rc1234680373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1235081500
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  makeFlags = ["PREFIX=$(out)"];
> +
> +  nativeBuildInputs = [pkg-config libtermkey unibilium libtool];
> +
> +  meta = with lib; {
> +    description = "a terminal interface construction kit";

I've forgot to mention the capitalization issue on the commit message, but it is also fixed.
