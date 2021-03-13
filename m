From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfmt: init at 1.2.0
Date: Sat, 13 Mar 2021 04:23:33 +0000
Message-ID: <116102.rc593565464@nixpkgs.nixlore.dev>
In-Reply-To: <116102.rc593511186@nixpkgs.nixlore.dev>
References: <116102@nixpkgs.nixlore.dev> <116102.rc593511186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116102#discussion_r593565464
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dfmt/default.nix b/pkgs/tools/text/dfmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +let
> +  inherit (python3.pkgs)
> +    buildPythonApplication
> +    fetchPypi
> +    pythonOlder;
> +in

I'm not a fan of global-scope `with` statements. I'd rather be explicit.
