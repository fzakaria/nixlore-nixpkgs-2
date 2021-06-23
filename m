From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support hvv_departures component
Date: Wed, 23 Jun 2021 18:18:24 +0000
Message-ID: <127935.rc657357270@nixpkgs.nixlore.dev>
In-Reply-To: <127935.rc657343331@nixpkgs.nixlore.dev>
References: <127935@nixpkgs.nixlore.dev> <127935.rc657343331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127935#discussion_r657357270
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygti/default.nix b/pkgs/development/python-modules/pygti/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "pygti.exceptions"
> +    "pygti.gti"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Access public transport information in Hamburg, Germany";
> +    homepage = "https://github.com/vigonotion/pygti";
> +    license = licenses.mit;

Okay, just opened an issue as well, so maybe you can add a close marker.

https://github.com/vigonotion/pygti/issues/71
