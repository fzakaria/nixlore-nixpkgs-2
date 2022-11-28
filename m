From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 22:55:56 +0000
Message-ID: <203468.rc1034134190@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034134190
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
> @@ -28,8 +27,6 @@ buildPythonPackage rec {
>      pygments
>      urwid
>      urwid-readline
> -  ] ++ lib.optionals (pythonOlder "3.7") [

Nitpick: can update `disabled` now to < 3.7 (separately, once this version is updated to 2022.1.3, even 3.7 is no longer supported)
