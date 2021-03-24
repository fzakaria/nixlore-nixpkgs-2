From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nose-timer: 1.0.0 -> 1.0.1, python3Packages.parameterized: 0.7.5 -> 0.8.1
Date: Wed, 24 Mar 2021 15:09:14 +0000
Message-ID: <115524.rc600574126@nixpkgs.nixlore.dev>
In-Reply-To: <115524.rc591352868@nixpkgs.nixlore.dev>
References: <115524@nixpkgs.nixlore.dev> <115524.rc591352868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115524#discussion_r600574126
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-timer/default.nix b/pkgs/development/python-modules/nose-timer/default.nix
> @@ -1,20 +1,42 @@
> [...]
> +    mock
> +    nose
> +    parameterized
> +    termcolor
> +  ];
> +
> +  checkPhase = ''
> +    nosetests --verbosity 2 tests

> It was requested to not use the hook in a previous comment here.

I meant that hooks are missing from the phase, see:

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md
