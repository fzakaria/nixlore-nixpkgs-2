From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudsmith-cli: init at 0.26.0
Date: Sat, 01 May 2021 17:02:03 +0000
Message-ID: <121393.rc624536557@nixpkgs.nixlore.dev>
In-Reply-To: <121393.rc624534832@nixpkgs.nixlore.dev>
References: <121393@nixpkgs.nixlore.dev> <121393.rc624534832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121393#discussion_r624536557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, urllib3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cloudsmith-api";
> +  version = "0.54.15";
> +
> +  format = "wheel";

In this case, it looks like the tests are just empty classes, probably because the library is just auto-generated from OpenAPI schema.
