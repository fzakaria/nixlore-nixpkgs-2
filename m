From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.rrd: init at 2.0.3
Date: Mon, 25 Sep 2023 11:44:21 +0000
Message-ID: <257246.rc1335769526@nixpkgs.nixlore.dev>
In-Reply-To: <257246.rc1335760577@nixpkgs.nixlore.dev>
References: <257246@nixpkgs.nixlore.dev> <257246.rc1335760577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257246#discussion_r1335769526
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  version = "2.0.3";
> +  sha256 = "sha256-pCFh5YzcioU7cs/ymJidy96CsPdkVt1ZzgKFTJK3MPc=";
> +
> +  nativeBuildInputs = [ pkg-config rrdtool ];
> +
> +  meta = {
> +    description = "PHP bindings to rrd tool system";

Fixed
