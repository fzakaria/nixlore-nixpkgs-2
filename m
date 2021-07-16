From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymunk: init at 6.0.0
Date: Fri, 16 Jul 2021 09:00:14 +0000
Message-ID: <130329.rc671085870@nixpkgs.nixlore.dev>
In-Reply-To: <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
References: <130329@nixpkgs.nixlore.dev> <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130329#discussion_r671085870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pymunk";
> +  version = "6.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04jqqd2y0wzzkqppbl08vyzgbcpl5qj946w8da2ilypqdx7j2akp";
> +    extension = "zip";

```suggestion
    extension = "zip";
    sha256 = "04jqqd2y0wzzkqppbl08vyzgbcpl5qj946w8da2ilypqdx7j2akp";
```
