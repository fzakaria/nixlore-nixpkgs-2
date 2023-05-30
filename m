From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: init at 1.0
Date: Tue, 30 May 2023 01:11:57 +0000
Message-ID: <234535.rc1209617927@nixpkgs.nixlore.dev>
In-Reply-To: <234535.patch.cf377038df02@nixpkgs.nixlore.dev>
References: <234535@nixpkgs.nixlore.dev> <234535.patch.cf377038df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234535#discussion_r1209617927
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "snagboot";
> +  version = "1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wtIcrd3s/ZfdYqi2a2+IvVYnJie5txJy6d2m+GjuhxU=";

```suggestion
    hash = "sha256-wtIcrd3s/ZfdYqi2a2+IvVYnJie5txJy6d2m+GjuhxU=";
```
