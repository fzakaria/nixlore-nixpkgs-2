From: "klchen0112" <klchen0112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 14:08:03 +0000
Message-ID: <248091.rc1288545065@nixpkgs.nixlore.dev>
In-Reply-To: <248091.rc1288434840@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.rc1288434840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288545065
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +let
> +  inherit pname version meta;
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
> +    name = "${pname}-${version}.AppImage";
> +    sha512 = "7NQmH42yzItReQ5WPdcbNPr/xed74H4UyDNlX5PGmoJRBpV1RdeuW1KRweIWfYNhw0KeqULVTjr/aCggoWp4WA==";

update-plexamp.sh is used to update the sha512 in default.nix. So  if i change to sha 256 , update-plexamp.sh could remove
