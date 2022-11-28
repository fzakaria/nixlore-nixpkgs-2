From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 22:50:50 +0000
Message-ID: <203468.rc1034131173@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034131173
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ircrobots/default.nix b/pkgs/development/python-modules/ircrobots/default.nix
> @@ -38,8 +37,6 @@ buildPythonPackage rec {
>      ircstates
>      async_stagger
>      async-timeout
> -  ] ++ lib.optionals (pythonOlder "3.7") [

Nitpick: Possible now to update `disabled` to older than Python 3.7
