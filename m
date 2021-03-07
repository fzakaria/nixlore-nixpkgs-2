From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sun, 07 Mar 2021 14:49:20 +0000
Message-ID: <115261.rc589041019@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910579@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r589041019
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +python37Packages.buildPythonApplication rec {
> +  pname = "eddy";
> +  version = "v1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "obdasystems";
> +    repo = pname;
> +    rev = version;

Resolved
