From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.sanic: disable some flaky tests
Date: Mon, 22 Nov 2021 13:14:17 +0000
Message-ID: <146682.rc754265392@nixpkgs.nixlore.dev>
In-Reply-To: <146682.patch.a11b863ecef8@nixpkgs.nixlore.dev>
References: <146682@nixpkgs.nixlore.dev> <146682.patch.a11b863ecef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146682#discussion_r754265392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -83,6 +83,8 @@ buildPythonPackage rec {
>      "test_create_server_main_convenience"
>      "test_debug"
>      "test_auto_reload"
> +    "test_no_exceptions_when_cancel_pending_request"
> +    "test_ipv6_address_is_not_wrapped"

there is a comment missing that those tests fail only when no IPv6 is enabled.
