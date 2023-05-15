From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Mon, 15 May 2023 05:37:36 +0000
Message-ID: <220616.rc1193344836@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176615778@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176615778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1193344836
X-GitHub-Login: LuisChDev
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

@solreynolds  :O you're right. How could I miss that? Well, I'll try my hand at building the package, probably this week or next weekend...
