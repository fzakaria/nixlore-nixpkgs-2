From: "solreynolds" <solreynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 12 May 2023 04:40:46 +0000
Message-ID: <220616.rc1191898913@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176615778@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176615778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1191898913
X-GitHub-Login: solreynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +let
> +  pname = "nordvpn";
> +  version = "3.15.5";
> +
> +  nordVPNBase = stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchurl {

I stumbled upon what I think is the NordVPN Linux client source at https://github.com/NordSecurity/nordvpn-linux.
