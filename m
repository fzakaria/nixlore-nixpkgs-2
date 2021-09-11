From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Sat, 11 Sep 2021 20:04:09 +0000
Message-ID: <125404.rc706663797@nixpkgs.nixlore.dev>
In-Reply-To: <125404.patch.d46e78fd76f9@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.patch.d46e78fd76f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r706663797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    sha256 = "0wbihyqbb4ndjg79qs8088zgrcg88km8khjhv2474y7nzjzkf43i";
> +  };
> +in
> +buildPythonPackage rec {
> +  pname = "parsedmarc";
> +  version = "7.0.1";
> +
> +  disabled = !isPy3k;

It is preferd to use pythonOlder.
