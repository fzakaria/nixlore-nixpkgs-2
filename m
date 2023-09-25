From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.rrd: init at 2.0.3
Date: Mon, 25 Sep 2023 11:45:54 +0000
Message-ID: <257246.rc1335771210@nixpkgs.nixlore.dev>
In-Reply-To: <257246.rc1335760977@nixpkgs.nixlore.dev>
References: <257246@nixpkgs.nixlore.dev> <257246.rc1335760977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257246#discussion_r1335771210
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config rrdtool ];
> +
> +  meta = {
> +    description = "PHP bindings to rrd tool system";
> +    license = lib.licenses.bsd0;
> +    homepage = "https://github.com/php/pecl-processing-rrd";
> +    maintainers = lib.teams.wdz.members;

Yes, this is the team of NixOS people from our company and we maintain all our modules and packages that we need for our infrastructure together.
