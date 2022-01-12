From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Wed, 12 Jan 2022 17:39:54 +0000
Message-ID: <154785.rc783302044@nixpkgs.nixlore.dev>
In-Reply-To: <154785.rc783299832@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev> <154785.rc783299832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#discussion_r783302044
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-drawio-filter/default.nix b/pkgs/tools/misc/pandoc-drawio-filter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonApplication rec {
> +  name = "pandoc-drawio-filter";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tfc";
> +    repo = "pandoc-drawio-filter";
> +    rev = "55192da626c639874153e643c1e003425083c4a1";

There are no tags. Shall i create a tag in the original repo, or are we ok without?
