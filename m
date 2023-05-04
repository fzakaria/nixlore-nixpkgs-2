From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butt: init at 0.1.37
Date: Thu, 04 May 2023 13:40:46 +0000
Message-ID: <229856.rc1185034593@nixpkgs.nixlore.dev>
In-Reply-To: <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
References: <229856@nixpkgs.nixlore.dev> <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229856#discussion_r1185034593
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/butt/default.nix b/pkgs/applications/audio/butt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, flac, libopus, libsamplerate, fdk_aac, dbus, openssl, curl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "butt";
> +  version = "0.1.37";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/butt/butt-${version}.tar.gz";
```

The `butt` will not change; therefore, no need to parameterize it.
