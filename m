From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fig: init at 1.0.56
Date: Sun, 27 Mar 2022 09:50:01 +0000
Message-ID: <164990.rc835881054@nixpkgs.nixlore.dev>
In-Reply-To: <164990.patch.fd1517131a9a@nixpkgs.nixlore.dev>
References: <164990@nixpkgs.nixlore.dev> <164990.patch.fd1517131a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164990#discussion_r835881054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fig/default.nix b/pkgs/development/tools/fig/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  revision = "414";
> +  src = fetchurl {
> +    name = "fig-${version}.dmg";
> +    url = "https://versions.withfig.com/fig%20${revision}.dmg";
> +    sha256 = "04cfvmxk187y4b0275b9mdy2y2c1vmvx4r95g0w0gwywzvz0p0rf";
> +  };
> +
> +  meta = with lib; {

Meta should always be last.
