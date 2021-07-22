From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 22 Jul 2021 00:57:53 +0000
Message-ID: <130105.rc674436788@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r674436788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pname = "aether";
> +  version = "2.0.0-dev.15";
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "https://static.getaether.net/Releases/Aether-${version}/2011262249.19338c93/linux/Aether-${version}%2B2011262249.19338c93.tar.gz";
> +      sha256 = "1hi8w83zal3ciyzg2m62shkbyh6hj7gwsidg3dn88mhfy68himf7";
> +      name = "aether-tarball.tar.gz";

```suggestion
      # % in the filename causes an error
      name = "aether-tarball.tar.gz";
```
