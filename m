From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: init at unstable-2020-07-01
Date: Mon, 20 Jun 2022 13:14:07 +0000
Message-ID: <178292.rc901649217@nixpkgs.nixlore.dev>
In-Reply-To: <178292.rc901557917@nixpkgs.nixlore.dev>
References: <178292@nixpkgs.nixlore.dev> <178292.rc901557917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178292#discussion_r901649217
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
> @@ -0,0 +1,38 @@
> [...]
> +, lib
> +, pkg-config
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deadbeef-musical-spectrum-plugin";
> +  version = "0.9";

I changed the version to `unstable-2020-07-01`.
