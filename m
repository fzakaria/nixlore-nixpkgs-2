From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knoxite: init at 2020-06-15
Date: Tue, 14 Jul 2020 13:15:45 +0000
Message-ID: <92809.rc454347386@nixpkgs.nixlore.dev>
In-Reply-To: <92809.rc453315803@nixpkgs.nixlore.dev>
References: <92809@nixpkgs.nixlore.dev> <92809.rc453315803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92809#discussion_r454347386
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/knoxite/default.nix b/pkgs/tools/backup/knoxite/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0fn0rw7xs1q3ybdcbnwwk61wn326n64085gv6qyrn0267vjrnhwj";
> +  };
> +
> +  vendorSha256 = "0cwz0ml384zyq85rln8yi8ymdbc6xb7zy3r2yg135js6r3jjripf";
> +
> +  meta = with stdenv.lib; {
> +    description     = "A secure data storage and backup system";
> +    homepage        = "https://www.knoxite.com";

There has been an [issue](https://github.com/containous/traefik/pull/7039) with our traefik which is fixed now.
