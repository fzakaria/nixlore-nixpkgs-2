From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Wed, 05 Jul 2023 16:41:10 +0000
Message-ID: <241537.rc1253370252@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.6e14c963974f@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.6e14c963974f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1253370252
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-S5IouRiibfL9zGHxNdtUitPDA25bx+Z7qBR+C2aDdjs=";
> +  };
> +
> +  doCheck = false; # TODO: xvfb stuff
> +
> +  meta = {
> +    description = "PyQt/PySide compatibility layer.";

```suggestion
    description = "PyQt/PySide compatibility layer";
```

Short description does not end with punctuation.
