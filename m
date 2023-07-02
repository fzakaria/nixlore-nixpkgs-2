From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: support for darwin
Date: Sun, 02 Jul 2023 01:59:57 +0000
Message-ID: <240092.rc1249088012@nixpkgs.nixlore.dev>
In-Reply-To: <240092@nixpkgs.nixlore.dev>
References: <240092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240092#discussion_r1249088012
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -28,6 +28,12 @@ let
>      rev = "v${version}";
>      sha256 = "sha256-BXTsBMlsymQHABWQCiv22Ia5jm2xv1jNy7Unwymtyp0=";
>    };
> +  # TODO: craftos2-lua supports bsd, freebsd, mingw, posix as well

If it's helpful, there's a full list of platforms here:

https://github.com/NixOS/nixpkgs/blob/193374f9756ea3d3bd91d38fdb7124c1104957c7/lib/systems/doubles.nix#L95
