From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Mon, 13 Sep 2021 11:59:41 +0000
Message-ID: <125404.rc707265800@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc706663797@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc706663797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r707265800
X-GitHub-Login: talyz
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

Changed to it both here and for `mailsuite`.
