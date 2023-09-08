From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deconz: init at 2.23.00
Date: Fri, 08 Sep 2023 03:11:03 +0000
Message-ID: <253885.rc1319306637@nixpkgs.nixlore.dev>
In-Reply-To: <253885.patch.2932ee753d24@nixpkgs.nixlore.dev>
References: <253885@nixpkgs.nixlore.dev> <253885.patch.2932ee753d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253885#discussion_r1319306637
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/deconz/default.nix b/pkgs/servers/deconz/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, libredirect
> +, makeWrapper
> +, gzip
> +, gnutar
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "deconz-${version}";

It looks like code from 5 years ago.

```suggestion
  pname = "deconz";
```
