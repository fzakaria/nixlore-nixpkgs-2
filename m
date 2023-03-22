From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Wed, 22 Mar 2023 12:43:16 +0000
Message-ID: <218614.rc1144749894@nixpkgs.nixlore.dev>
In-Reply-To: <218614.rc1144529139@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev> <218614.rc1144529139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#discussion_r1144749894
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -12,14 +12,14 @@ buildPythonPackage rec {
>    pname = "blis";
>    # Do not update to BLIS 0.9.x until the following issue is resolved:
>    # https://github.com/explosion/thinc/issues/771#issuecomment-1255825935
> -  version = "0.7.9";
> +  version = "0.9.1";

Feel free to set `passthru.skipBulkUpdate` until that is resolved.
