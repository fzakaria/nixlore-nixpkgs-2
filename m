From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.siobrultech-protocols: 0.7.0 -> 0.9.0
Date: Thu, 13 Apr 2023 13:48:55 +0000
Message-ID: <225959.rc1165551745@nixpkgs.nixlore.dev>
In-Reply-To: <225959.patch.10955eda6a77@nixpkgs.nixlore.dev>
References: <225959@nixpkgs.nixlore.dev> <225959.patch.10955eda6a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225959#discussion_r1165551745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siobrultech-protocols/default.nix b/pkgs/development/python-modules/siobrultech-protocols/default.nix
> @@ -36,6 +36,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "A Sans-I/O Python client library for Brultech Devices";
>      homepage = "https://github.com/sdwilsh/siobrultech-protocols";
> +    changelog = "https://github.com/sdwilsh/siobrultech-protocols/releases/tag/v${version}";

That's not a full changelog. Please remove the commit.
