From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.13.1 -> 0.15.2
Date: Wed, 23 Dec 2020 12:27:50 +0000
Message-ID: <107457.rc547934910@nixpkgs.nixlore.dev>
In-Reply-To: <107457.patch.5be624ae2aae@nixpkgs.nixlore.dev>
References: <107457@nixpkgs.nixlore.dev> <107457.patch.5be624ae2aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107457#discussion_r547934910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -1,53 +1,70 @@
> [...]
> +    mv docs/reference $doc/share/doc/umockdev/
> +  '';
> +
>    meta = with stdenv.lib; {
>      description = "Mock hardware devices for creating unit tests";
>      license = licenses.lgpl2;
> -    maintainers = with maintainers; [];
> +    maintainers = with maintainers; [ ];

Would you mind adding yourself here?
