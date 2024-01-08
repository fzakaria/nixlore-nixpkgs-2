From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Mon, 08 Jan 2024 10:19:03 +0000
Message-ID: <250953.rc1444401693@nixpkgs.nixlore.dev>
In-Reply-To: <250953.rc1441700159@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev> <250953.rc1441700159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#discussion_r1444401693
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -26,10 +44,27 @@ in buildPythonApplication rec {
> [...]
> +  pythonPath = with pythonPackages; [
> +    bsddb3
> +    pyicu
> +    pygobject3
> +    pycairo
> +    jsonschema
> +    mock
> +    lxml

done.
