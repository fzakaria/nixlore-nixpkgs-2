From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] home-assistant: 2021.11.4 -> 2021.12.0
Date: Sun, 12 Dec 2021 19:27:01 +0000
Message-ID: <150420.rc767316915@nixpkgs.nixlore.dev>
In-Reply-To: <150420.rc767305217@nixpkgs.nixlore.dev>
References: <150420@nixpkgs.nixlore.dev> <150420.rc767305217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150420#discussion_r767316915
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "whirlpool-sixth-sense";
> -  version = "unstable-2021-08-22";
> +  version = "unstable-0.15.1";

Indeed, that is an unintended downgrade gone wrong. Dropped the commit.
