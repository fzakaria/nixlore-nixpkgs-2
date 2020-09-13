From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barman: init 2.11
Date: Sun, 13 Sep 2020 17:22:01 +0000
Message-ID: <97880.rc487554623@nixpkgs.nixlore.dev>
In-Reply-To: <97880.rc487545161@nixpkgs.nixlore.dev>
References: <97880@nixpkgs.nixlore.dev> <97880.rc487545161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97880#discussion_r487554623
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ dateutil argh psycopg2 boto3 argcomplete ];
> +
> +  # Tests are not present in tarball
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://www.2ndquadrant.com/fr/resources/barman/";

Good catch, bored of automatic redirects ....
