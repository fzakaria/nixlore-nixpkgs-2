From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urwid-readline: 0.12 -> 0.13
Date: Sun, 11 Apr 2021 21:29:13 +0000
Message-ID: <118888.rc611248538@nixpkgs.nixlore.dev>
In-Reply-To: <118888.rc610476061@nixpkgs.nixlore.dev>
References: <118888@nixpkgs.nixlore.dev> <118888.rc610476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118888#discussion_r611248538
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

Should https://github.com/NixOS/nixpkgs/commit/2fd38834a82a0b78681d1b9f9005d85ec0b243f1 be reverted to still support ``requests[security]``? Otherwise we would need to do this for all packages using ``requests[security]``.
