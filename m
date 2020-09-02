From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Wed, 02 Sep 2020 19:23:37 +0000
Message-ID: <96951.rc482332829@nixpkgs.nixlore.dev>
In-Reply-To: <96951.rc481864774@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev> <96951.rc481864774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#discussion_r482332829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix b/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "04snnfz5jxxpjkrwa7dchc2h4shszi8mq9g3ihvsvipgzjw3d498";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    cmake

See https://github.com/jtojnar/nixpkgs-hammering/blob/680780f5e01996cda775d38a9991243268808b38/explanations/meson-cmake.md
