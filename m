From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:27:25 +0000
Message-ID: <146430.rc752468109@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.6bd0a5beac96@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.6bd0a5beac96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752468109
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
This makes overriding pytest versions harder than necessary. Also are you sure some of those are not checkInputs?
