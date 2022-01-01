From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sat, 01 Jan 2022 18:49:17 +0000
Message-ID: <152957.rc777129838@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc777055100@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc777055100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r777129838
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      '';
> +      meta = {
> +        maintainers = [ lib.maintainers.SomeoneSerge ];
> +        license = lib.licenses.bsd2;
> +        description = "Open source Structure-from-Motion pipeline";
> +      };
> +    };
> +in

Yes, I'll remove it. I was playing with splitting the binary part of the package before submission and left out the `let ... in`
