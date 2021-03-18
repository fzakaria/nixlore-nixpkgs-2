From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Thu, 18 Mar 2021 20:11:40 +0000
Message-ID: <108512.rc597209446@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r597209446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/dmg.nix b/pkgs/applications/video/lossless-cut-bin/dmg.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${nameSource}";
> +    name = nameSource;
> +    sha256 = "1z7h6mwb6dwdj9hy5kfpxc065nn81fbq860afrl1r8xq26rpz2wp";
> +  };
> +in stdenvNoCC.mkDerivation {
> +
> +  inherit pname version src;

```suggestion
in stdenvNoCC.mkDerivation {
  inherit pname version src;
```
