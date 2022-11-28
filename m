From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 22:57:26 +0000
Message-ID: <203468.rc1034135055@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034135055
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -34,8 +33,6 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      CommonMark
>      pygments
> -  ] ++ lib.optionals (pythonOlder "3.7") [

Nitpick: we can update the `disabled` property
