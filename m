From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Sat, 28 Jan 2023 16:44:26 +0000
Message-ID: <212801.rc1089774443@nixpkgs.nixlore.dev>
In-Reply-To: <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1089774443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,33 @@
> +{ fetchurl, jdk, lib, rlwrap, stdenv }:
> +stdenv.mkDerivation rec {
> +  name = "frink";
> +  src = fetchurl {
> +    url = "https://frinklang.org/frinkjar/frink.jar";

```suggestion
    # Upstream does not provide versioned download links
    url = "https://web.archive.org/web/20230128164131/https://frinklang.org/frinkjar/frink.jar
";
```
