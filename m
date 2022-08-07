From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zadnegoale: init at 0.6.5
Date: Sun, 07 Aug 2022 09:00:03 +0000
Message-ID: <185475.rc939633054@nixpkgs.nixlore.dev>
In-Reply-To: <185475.patch.ee39cb65c56e@nixpkgs.nixlore.dev>
References: <185475@nixpkgs.nixlore.dev> <185475.patch.ee39cb65c56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185475#discussion_r939633054
X-GitHub-Login: viraptor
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

I believe this can be just `rev = version`
