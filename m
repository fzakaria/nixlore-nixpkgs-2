From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 05:40:58 +0000
Message-ID: <198825.rc1027039129@nixpkgs.nixlore.dev>
In-Reply-To: <198825.patch.d8c6b21d9100@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.patch.d8c6b21d9100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027039129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  pythonRelaxDeps = [ "protobuf" ];
> +
> +  disabledTests = [
> +    # With the way we patch austin-python to find austin (from the Nix store
> +    # instead of $PATH) the tests always find a proper austin binary, causing
> +    # them to fail. This is fine, it just means the error condition this is
> +    # trying to test cannot happen with Nix.

Please short this comment
