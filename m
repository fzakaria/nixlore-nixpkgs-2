From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 15:17:25 +0000
Message-ID: <146430.rc753282248@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc752468109@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc752468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753282248
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    appdirs
> +    click
> +    diskcache
> +    jinja2
> +    jsonschema
> +    pytest

Good point, moving the testing stuff to `checkInputs` now
