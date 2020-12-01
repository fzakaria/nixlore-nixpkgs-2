From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdl-dump: init at 20202807
Date: Tue, 01 Dec 2020 00:25:12 +0000
Message-ID: <105514.rc532991695@nixpkgs.nixlore.dev>
In-Reply-To: <105514.patch.e1e750a52ce2@nixpkgs.nixlore.dev>
References: <105514@nixpkgs.nixlore.dev> <105514.patch.e1e750a52ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105514#discussion_r532991695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdl-dump/default.nix b/pkgs/tools/misc/hdl-dump/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, upx
> +}:
> +
> +let
> +  version = "20202807";
> +  pname = "hdl-dump";
> +in stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "hdl-dump";
  version = "20202807";
```
