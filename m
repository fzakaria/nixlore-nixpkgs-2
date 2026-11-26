From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 26 Nov 2026 22:01:18 +0000
Message-ID: <207188.rc4713695115@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.1b0bcfbef131@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.1b0bcfbef131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r4713695115
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    inform
> +    sly
> +  ];
> +
> +  # this has a circular dependency on quantiphy

But quantiphy doesn't depend on rkm-codes, does it?
