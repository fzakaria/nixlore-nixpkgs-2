From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Fri, 10 Mar 2023 08:54:19 +0000
Message-ID: <219366.rc1132105226@nixpkgs.nixlore.dev>
In-Reply-To: <219366.rc1131665317@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.rc1131665317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1132105226
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "bytewax";
> +  version = "0.15.1";
> +  format = "pyproject";
> +
> +  # Bytewax not supported on 3.11

Removed requested line
