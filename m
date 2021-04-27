From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghp-import: 0.5.5 -> 1.1.0
Date: Tue, 27 Apr 2021 06:33:47 +0000
Message-ID: <120794.rc620905450@nixpkgs.nixlore.dev>
In-Reply-To: <120794.rc620700322@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev> <120794.rc620700322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794#discussion_r620905450
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ghp-import";
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "wiqc4Qw3dT4miNFk12WnANrkuNefptsKLDEyuniBiU8=";

Done.
