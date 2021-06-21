From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:37:04 +0000
Message-ID: <127724.rc655748282@nixpkgs.nixlore.dev>
In-Reply-To: <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655748282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wikidpad/default.nix b/pkgs/applications/misc/wikidpad/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      lgpl21 # components listed in license-spelladdon.txt
> +      psfl # relativedelta.py
> +      wxWindows # WikidPad/lib/aui
> +    ];
> +    maintainers = with maintainers; [ deliciouslytyped ];
> +    platforms = platforms.linux; # There is also a setup_macosx.py, but deliciouslytyped is unable to test that platform.
> +                                 # Windows is also supported, but nixpkgs is currently not portable to it.
> +    inherit mainProgram;

```suggestion
    mainProgram = "WikidPad";
```
