From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.url-normalize: init at 1.4.3
Date: Tue, 19 Jan 2021 19:10:03 +0000
Message-ID: <109994.rc560418425@nixpkgs.nixlore.dev>
In-Reply-To: <109994.rc560387255@nixpkgs.nixlore.dev>
References: <109994@nixpkgs.nixlore.dev> <109994.rc560387255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109994#discussion_r560418425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/url-normalize/default.nix b/pkgs/development/python-modules/url-normalize/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "url-normalize";
> +  version = "1.4.3";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {

Not a lot of packages have that and I wouldn't nit people about it. So it is nice to have but not hard required.
