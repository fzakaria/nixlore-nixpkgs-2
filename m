From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Thu, 08 Jul 2021 09:28:02 +0000
Message-ID: <129535.rc666026668@nixpkgs.nixlore.dev>
In-Reply-To: <129535.rc665938265@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev> <129535.rc665938265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#discussion_r666026668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nat/default.nix b/pkgs/tools/misc/nat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256:1kzsh8c1q51bfvpq13a1i74ss9yms4zjw8gxx2fggj69xhpy3pkg";
> +
> +  meta = with lib; {
> +    description = "`ls` alternative with useful info and a splash of color art";
> +    homepage = "https://github.com/willdoescode/nat";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.tejasag ];

rust defaults to unix, so this should be fine like it is.
