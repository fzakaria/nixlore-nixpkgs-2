From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 16:24:34 +0000
Message-ID: <113406.rc577753769@nixpkgs.nixlore.dev>
In-Reply-To: <113406.patch.27714804779c@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.patch.27714804779c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577753769
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    furl
> +    jsonschema
> +    mock
> +    requests
> +    xmltodict

This list doesn't add up with requirements.txt. What is true?
