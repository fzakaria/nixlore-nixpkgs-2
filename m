From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.geojson-client: init at 0.5
Date: Sun, 24 Jan 2021 21:21:26 +0000
Message-ID: <110720.rc563351722@nixpkgs.nixlore.dev>
In-Reply-To: <110720.patch.55f568bf56b9@nixpkgs.nixlore.dev>
References: <110720@nixpkgs.nixlore.dev> <110720.patch.55f568bf56b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110720#discussion_r563351722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-client/default.nix b/pkgs/development/python-modules/geojson-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, haversine
> +, pytz
> +, requests
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "geojson_client";

```suggestion
  pname = "geojson-client";
```
