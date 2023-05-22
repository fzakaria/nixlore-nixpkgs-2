From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mov-cli: unstable-2022-06-30 -> 1.3.8
Date: Mon, 22 May 2023 01:58:41 +0000
Message-ID: <229837.rc1199880092@nixpkgs.nixlore.dev>
In-Reply-To: <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
References: <229837@nixpkgs.nixlore.dev> <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229837#discussion_r1199880092
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
> @@ -1,29 +1,54 @@
> [...]
> +    propagatedBuildInputs = [
> +      pkgs.python310Packages.poetry-core
> +      pkgs.python310Packages.pycryptodome
> +      pkgs.python310Packages.lxml
> +      pkgs.python310Packages.six
> +      pkgs.python310Packages.beautifulsoup4
> +      pkgs.python310Packages.tldextract
> +      (pkgs.python310Packages.httpx.overrideAttrs (old: {

See https://github.com/NixOS/nixpkgs/pull/229837/files#r1199879940
