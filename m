From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 23:01:56 +0000
Message-ID: <203468.rc1034137702@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034137702
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -67,7 +66,6 @@ buildPythonPackage rec {
>      typing-extensions
>    ] ++ lib.optionals (pythonOlder "3.7") [
>      contextvars
> -    dataclasses
>    ];

Nitpick: can update the `disabled` property
