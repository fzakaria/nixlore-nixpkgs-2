From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Thu, 18 Nov 2021 16:26:31 +0000
Message-ID: <120322.rc752413660@nixpkgs.nixlore.dev>
In-Reply-To: <120322.rc706601064@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.rc706601064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r752413660
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -58,14 +61,29 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    flake8
> +    pytest
> +    send2trash
> +    tox
> +  ];
> +
> +  checkPhase = ''
> +    tox

Fixed.
