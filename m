From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:10:08 +0000
Message-ID: <249464.rc1329669590@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305963445@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305963445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329669590
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euclid3/default.nix b/pkgs/development/python-modules/euclid3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.01";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-JbgnpXrb/Zo/qGJeQ6vD6Qf2HeYiND5+U4SC75tG/Qs=";
> +  };
> +

Marking this resolved. Please reopen if you have a better idea for what to do here!
