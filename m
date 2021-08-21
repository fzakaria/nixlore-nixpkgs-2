From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 21 Aug 2021 15:45:58 +0000
Message-ID: <132900.rc693369604@nixpkgs.nixlore.dev>
In-Reply-To: <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev> <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#discussion_r693369604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -15,21 +16,19 @@ buildPythonPackage rec {
> [...]
>    meta = {
>      description = "Twisted-based Tor controller client, with state-tracking and configuration abstractions";
>      homepage = "https://github.com/meejah/txtorcon";
> -    maintainers = with lib.maintainers; [ jluttine ];
> +    maintainers = with lib.maintainers; [ jluttine exarkun ];
>      # Currently broken on Python 2.7. See
>      # https://github.com/NixOS/nixpkgs/issues/71826
>      broken = isPy27;

This can probably be moved to an disabled olderThan X.
