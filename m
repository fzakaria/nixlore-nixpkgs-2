From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 22:46:37 +0000
Message-ID: <203468.rc1034128600@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034128600
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -35,8 +34,6 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      grpclib
>      python-dateutil
> -  ] ++ lib.optionals (pythonOlder "3.7") [
> -    dataclasses

Nitpick: We can update the `disabled` property now too, since we're dropping support for Python 3.6 in nixpkgs.
