From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 21:55:55 +0000
Message-ID: <129387.rc664902971@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664480436@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664480436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664902971
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "libcamera";
> +  version = "1.0.0";
> +
> +  src = fetchgit {
> +    url = "git://linuxtv.org/libcamera.git";
> +    rev = "040a6dcfbccaf1005da2c571769b1f89df1f07cf";

Unfortunately not, I checked and there aren't any tags.
