From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Fri, 11 Aug 2023 15:43:35 +0000
Message-ID: <248456.rc1291522935@nixpkgs.nixlore.dev>
In-Reply-To: <248456.rc1291172612@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev> <248456.rc1291172612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#discussion_r1291522935
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,71 +1,117 @@
> [...]
> +    url = "https://data.iana.org/time-zones/releases/tzdata${tzdb_version}.tar.gz";
> +    stripRoot = false;
> +    hash = "sha256-G/IC0EHQcuXUTr2G/6Kn1giC0d1WC9hHIE2fQI26rlM=";
> +  };
> +  cacert = fetchurl {
> +    url = "https://curl.se/ca/cacert-${cacert_version}.pem";
> +    hash = "sha256-X63K6QqkrgQRUPji0mw32YBSLNtJ+SP8HhteuNdOca0=";
> +  };

I would assume best effort with whatever compatible packages exist currently is fine, but a committer could have a different opinion. In that case I'll happily help get the other things available as individual packages
