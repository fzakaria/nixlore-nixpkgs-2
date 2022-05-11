From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Wed, 11 May 2022 20:48:45 +0000
Message-ID: <172016.rc870742941@nixpkgs.nixlore.dev>
In-Reply-To: <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r870742941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/nginx-doc/default.nix b/pkgs/data/documentation/nginx-doc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +# $out/bin/nginx, but we have no better options.
> +stdenv.mkDerivation {
> +  pname = "nginx-doc-unstable";
> +  version = "2022-05-05";
> +  src = fetchhg {
> +    url = "https://hg.nginx.org/nginx.org";
> +    sha256 = "029n4mnmjw94h01qalmjgf1c2h3h7wm798xv5knk3padxiy4m28b";
> +    rev = "a3aee2697d4e";

```suggestion
    rev = "a3aee2697d4e";
    sha256 = "029n4mnmjw94h01qalmjgf1c2h3h7wm798xv5knk3padxiy4m28b";
```
normally we always try to write the sha last.
