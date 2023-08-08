From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: fix cross compilation and add advanced options
Date: Tue, 08 Aug 2023 15:28:29 +0000
Message-ID: <244670.rc1287292920@nixpkgs.nixlore.dev>
In-Reply-To: <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
References: <244670@nixpkgs.nixlore.dev> <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244670#discussion_r1287292920
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/clippy-helper.nix b/pkgs/servers/frr/clippy-helper.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "frr-clippy-helper";
> +  version = frr_version;
> +
> +  src = frr_source;

```suggestion
  src = frrSource;
```
