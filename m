From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Mon, 19 Feb 2024 01:49:44 +0000
Message-ID: <257062.rc1493919043@nixpkgs.nixlore.dev>
In-Reply-To: <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev> <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#discussion_r1493919043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +, python3
> +, wrapGAppsHook4
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "turtle";
> +  version = "0.6";
> +  src = fetchFromGitLab {

A new line here and there similar to other packages would help readability a lot.
