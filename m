From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucg: init at 20190225
Date: Mon, 30 Nov 2020 01:27:42 +0000
Message-ID: <105411.rc532303481@nixpkgs.nixlore.dev>
In-Reply-To: <105411.patch.4bcdf302e1d7@nixpkgs.nixlore.dev>
References: <105411@nixpkgs.nixlore.dev> <105411.patch.4bcdf302e1d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105411#discussion_r532303481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pcre
> +}:
> +
> +let
> +  pname = "ucg";
> +  version = "20190225";
> +in stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "ucg";
  version = "20190225";
```
