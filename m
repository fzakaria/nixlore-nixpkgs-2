From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdl-dump: init at 2020-07-28
Date: Fri, 27 Nov 2020 01:42:19 +0000
Message-ID: <101243.rc531318535@nixpkgs.nixlore.dev>
In-Reply-To: <101243.patch.8c162af0ae58@nixpkgs.nixlore.dev>
References: <101243@nixpkgs.nixlore.dev> <101243.patch.8c162af0ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101243#discussion_r531318535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdl-dump/default.nix b/pkgs/tools/misc/hdl-dump/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, upx }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.9.2.20202807";
> +  pname = "hdl_dump";
> +
> +  # playstation2/hdl-dump is outdated

```suggestion
  # https://github.com/playstation2/hdl-dump is outdated
```
