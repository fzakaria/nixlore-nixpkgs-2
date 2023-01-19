From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyhon3Packages.deal: fix build by disabling test
Date: Thu, 19 Jan 2023 12:23:19 +0000
Message-ID: <211262.rc1081192818@nixpkgs.nixlore.dev>
In-Reply-To: <211262.rc1073543887@nixpkgs.nixlore.dev>
References: <211262@nixpkgs.nixlore.dev> <211262.rc1073543887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211262#discussion_r1081192818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -77,6 +77,8 @@ buildPythonPackage rec {
>      "test_scheme_contract_is_satisfied_when_setting_arg"
>      "test_scheme_contract_is_satisfied_within_chain"
>      "test_scheme_errors_rewrite_message"
> +    # broken since pytest > 7.1.3

The comment should probably include that the stacktrace since pytest 7.1.3 no longer matches upstreams assertion.
