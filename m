From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Thu, 08 Apr 2021 20:09:38 +0000
Message-ID: <112434.rc610062091@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r610062091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxbe/default.nix b/pkgs/development/python-modules/pyxbe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "pyxbe";
> +  version = "20210110-${lib.strings.substring 0 7 rev}";
> +  rev = "a7ae1bb21b02a57783831eb080c1edbafaad1d5d";
> +
> +  src = fetchFromGitHub {
> +    owner = "mborgerson";
> +    repo = pname;
> +    inherit rev;

```suggestion
    rev = "a7ae1bb21b02a57783831eb080c1edbafaad1d5d";
```
