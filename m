From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcyaml: init at 1.1.0
Date: Tue, 09 Feb 2021 00:06:30 +0000
Message-ID: <98872.rc572464985@nixpkgs.nixlore.dev>
In-Reply-To: <98872.patch.c86127cd0319@nixpkgs.nixlore.dev>
References: <98872@nixpkgs.nixlore.dev> <98872.patch.c86127cd0319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98872#discussion_r572464985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0428p0rwq71nhh5nzcbapsbrjxa0x5l6h6ns32nxv7j624f0zd93";
> +  };
> +
> +  buildInputs = [ libyaml ];
> +
> +  makeFlags = [ "VARIANT=release" "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
stdenv.lib got recently deprecated.
