From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Wed, 26 Jul 2023 12:19:16 +0000
Message-ID: <237915.rc1274873186@nixpkgs.nixlore.dev>
In-Reply-To: <237915.rc1271564452@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.rc1271564452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1274873186
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,73 @@
> [...]
> -  preCheck = ''
> -    cd altair/tests
> -  '';
> +  disabledTestPaths = [
> +    # Disabled because it requires internet connectivity
> +    "tests/test_examples.py"
> +    # TODO: Disabled because of missing altair_viewer package
> +    "tests/vegalite/v5/test_api.py"

done
