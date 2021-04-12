From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urwid-readline: 0.12 -> 0.13
Date: Mon, 12 Apr 2021 00:48:27 +0000
Message-ID: <118888.rc611272274@nixpkgs.nixlore.dev>
In-Reply-To: <118888.rc610476061@nixpkgs.nixlore.dev>
References: <118888@nixpkgs.nixlore.dev> <118888.rc610476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118888#discussion_r611272274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip/default.nix b/pkgs/development/python-modules/zulip/default.nix
> @@ -26,12 +29,22 @@ buildPythonPackage rec {
>      requests
>      matrix-client
>      distro
> +
> +    # from requests[security]
> +    cryptography
> +    pyopenssl

Yeah. Not sure how to properly handle this. Maybe we can add a requests-security if many packages require those extra packages.
