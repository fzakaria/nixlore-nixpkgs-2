From: "jaduff" <jaduff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflinuxprint: init at 1.1.3-4
Date: Wed, 16 Aug 2023 13:32:32 +0000
Message-ID: <245727.rc1295905633@nixpkgs.nixlore.dev>
In-Reply-To: <245727.rc1278542053@nixpkgs.nixlore.dev>
References: <245727@nixpkgs.nixlore.dev> <245727.rc1278542053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245727#discussion_r1295905633
X-GitHub-Login: jaduff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fflinuxprint/default.nix b/pkgs/misc/cups/drivers/fflinuxprint/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "fflinuxprint";
> +  version = "1.1.3-4";
> +
> +  src = fetchurl {
> +    url = "https://support-fb.fujifilm.com/driver_downloads/fflinuxprint_1.1.3-4_amd64.deb";
> +    sha256 = "434a81e20bc459ad74286b7a4a7815aab6b115e3f1210eb69d3ac5678e2fcab5";

Done.
