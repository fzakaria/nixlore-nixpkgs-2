From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 19 Jun 2023 21:53:34 +0000
Message-ID: <238378.rc1234499163@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1234499163
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hfst-ospell/default.nix b/pkgs/applications/misc/hfst-ospell/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, libxmlxx
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hfst-ospell";
> +  version = "0.5.3";
> +  buildInputs = [

Nit: a bit unusual order, more common is `pname`, `version`, `src`, `nativeBuildInputs`, `buildInputs`, `meta`.
