From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: fix fetchFromGitHub rev
Date: Fri, 06 Jan 2023 14:11:05 +0000
Message-ID: <208618.rc1063464509@nixpkgs.nixlore.dev>
In-Reply-To: <208618.patch.4572ff0cb21b@nixpkgs.nixlore.dev>
References: <208618@nixpkgs.nixlore.dev> <208618.patch.4572ff0cb21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208618#discussion_r1063464509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -110,6 +110,10 @@ buildPythonPackage rec {
>      "test_flowview"
>      # ValueError: Exceeds the limit (4300) for integer string conversion
>      "test_roundtrip_big_integer"
> +
> +    "test_wireguard"
> +    "test_commands_exist"
> +    "test_statusbar"

This is missing a comment why those are disabled
