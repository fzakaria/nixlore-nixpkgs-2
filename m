From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: install with poetry
Date: Thu, 17 Feb 2022 11:53:18 +0000
Message-ID: <160132.rc808968397@nixpkgs.nixlore.dev>
In-Reply-To: <160132.rc806812408@nixpkgs.nixlore.dev>
References: <160132@nixpkgs.nixlore.dev> <160132.rc806812408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160132#discussion_r808968397
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -78,6 +81,7 @@ buildPythonPackage rec {
>      tables
>      toolz
>    ] ++ lib.optionals (pythonOlder "3.8") [
> +    # TODO: remove when ibis 3.0.0 is released

Done. Thanks!
