From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.HAP-python: 3.4.0 -> 3.4.1
Date: Sat, 03 Apr 2021 14:01:39 +0000
Message-ID: <118234.rc606668290@nixpkgs.nixlore.dev>
In-Reply-To: <118234.rc605800730@nixpkgs.nixlore.dev>
References: <118234@nixpkgs.nixlore.dev> <118234.rc605800730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118234#discussion_r606668290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -368,6 +369,10 @@ in with py.pkgs; buildPythonApplication rec {
>      # generic/test_camera.py: AssertionError: 500 == 200
>      "test_fetching_without_verify_ssl"
>      "test_fetching_url_with_verify_ssl"
> +    # Homekit tests are faling due to missing dependency PyTurboJPEG

Packaging it here: https://github.com/NixOS/nixpkgs/pull/118407
