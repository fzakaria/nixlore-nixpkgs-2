From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2orgpy: init at 0.4.0
Date: Tue, 26 Sep 2023 03:52:51 +0000
Message-ID: <203015.rc1336595303@nixpkgs.nixlore.dev>
In-Reply-To: <203015.patch.77f2a209e919@nixpkgs.nixlore.dev>
References: <203015@nixpkgs.nixlore.dev> <203015.patch.77f2a209e919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203015#discussion_r1336595303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ical2orgpy/default.nix b/pkgs/tools/misc/ical2orgpy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tzlocal
> +    recurring-ical-events
> +  ];
> +  checkInputs = with python3Packages; [ freezegun pytest pyyaml ];
> +  nativeBuildInputs = [ python3Packages.pbr ];
> +
> +  meta = with lib; {
> +    description = "Converting ICAL file into org-mode format.";

```suggestion
    description = "Converting ICAL file into org-mode format";
```
see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
