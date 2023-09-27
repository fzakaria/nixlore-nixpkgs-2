From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 14:15:42 +0000
Message-ID: <197607.rc1338685577@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1334942104@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1334942104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338685577
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -180,6 +180,115 @@
>      };
>    };
>  
> +  msodbcsql18 =
> +    if stdenv.targetPlatform.isDarwin

> 1. ... FWIW I started doing this and it seems to result in _more_ duplication.

Sounds surprising... Sparing the `meta` duplication seems to win this IMO.

> 2. ...

That's too complicated in my opinion.

> 3. ...

No no no.
