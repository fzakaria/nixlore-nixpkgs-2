From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Mon, 22 May 2023 19:16:42 +0000
Message-ID: <232862.rc1200937020@nixpkgs.nixlore.dev>
In-Reply-To: <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1200937020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  version = "0.8.1";
> +  source-hash = "sha256-nNkcK9MmhL6HbiR8yE2OI/XbBATyJ8qNIUDmJwXxD6I=";
> +  web-assets-hash = "sha256-PGllF0aGI7fSF0U6MIkgeGc+Oa0eEdiG0OWuHCe67Ko=";
> +
> +  web-assets = fetchurl {
> +    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
> +    sha256 = web-assets-hash;

```suggestion
    hash = web-assets-hash;
```
