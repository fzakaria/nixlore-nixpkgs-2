From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zadnegoale: init at 0.6.5
Date: Mon, 08 Aug 2022 07:34:32 +0000
Message-ID: <185475.rc939916171@nixpkgs.nixlore.dev>
In-Reply-To: <185475.rc939633054@nixpkgs.nixlore.dev>
References: <185475@nixpkgs.nixlore.dev> <185475.rc939633054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185475#discussion_r939916171
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zadnegoale/default.nix b/pkgs/development/python-modules/zadnegoale/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "bieniu";
> +    repo = pname;
> +    rev = "refs/tags/${version}";

`rev = version` would work but with the first automatic update it would be adjusted to make it more robust.
