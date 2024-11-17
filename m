From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rsinstrument: init at 1.53.1
Date: Sun, 17 Nov 2024 16:16:33 +0000
Message-ID: <236290.rc1845512708@nixpkgs.nixlore.dev>
In-Reply-To: <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
References: <236290@nixpkgs.nixlore.dev> <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236290#discussion_r1845512708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsinstrument/default.nix b/pkgs/development/python-modules/rsinstrument/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [ pyvisa ];
> +
> +  pythonImportsCheck = [ "RsInstrument" ];
> +
> +  doCheck = false; # package contains no tests
> +
> +  meta = {
> +    description = "Provides a convenient way of communicating with R&S instruments";

```suggestion
    description = "Library to communicate with Rohde & Schwarz instruments";
```
