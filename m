From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Tue, 02 Mar 2021 23:06:16 +0000
Message-ID: <113406.rc585977260@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577753769@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577753769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r585977260
X-GitHub-Login: fabaff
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

Yes, it should. And it seems that the minimal supported Python release is 3.5 (as `aiohttp` is used).
