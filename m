From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygments: 2.13.0 -> 2.14.0
Date: Thu, 19 Jan 2023 15:50:03 +0000
Message-ID: <208594.rc1081468239@nixpkgs.nixlore.dev>
In-Reply-To: <208594.patch.1f726eee0062@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev> <208594.patch.1f726eee0062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594#discussion_r1081468239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -106,6 +106,12 @@ buildPythonPackage rec {
> [...]
>      # test anything substantial
>      "test_ext_imgconverter"
> +
> +    # fails with pygments 2.14
> +    # TODO remove for sphinx 6
> +    "test_viewcode"
> +    "test_additional_targets_should_be_translated"
> +    "test_additional_targets_should_not_be_translated"

Does this break the actual code? I am a bit reluctant.
