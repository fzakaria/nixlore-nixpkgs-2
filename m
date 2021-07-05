From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juju: init at 2.8.7
Date: Mon, 05 Jul 2021 17:01:46 +0000
Message-ID: <129279.rc664054463@nixpkgs.nixlore.dev>
In-Reply-To: <129279.rc664046505@nixpkgs.nixlore.dev>
References: <129279@nixpkgs.nixlore.dev> <129279.rc664046505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129279#discussion_r664054463
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/juju/default.nix b/pkgs/applications/networking/juju/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +pkgs.buildGoModule rec {
> +  pname = "juju";
> +  version = "2.8.7";
> +
> +  # Disable tests because it attempts to use a mongodb instance
> +  doCheck = false;
> +
> +  src = pkgs.fetchFromGitHub {

Fixed.
