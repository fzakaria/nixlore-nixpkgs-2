From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Thu, 20 Jul 2023 21:07:49 +0000
Message-ID: <194310.rc1269966924@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc1266596106@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc1266596106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r1269966924
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/curl-impersonate.nix b/nixos/tests/curl-impersonate.nix
> @@ -0,0 +1,158 @@
> [...]
> +      coreutils
> +      python3Packages.pytest
> +      nghttp2
> +      tcpdump
> +    ]}"
> +    export PYTHONPATH="${with pkgs.python3Packages; makePythonPath [
> +      pyyaml
> +      pytest

It looks like it does work without `pytest` in `PYTHONPATH`. So I can remove it, sure
