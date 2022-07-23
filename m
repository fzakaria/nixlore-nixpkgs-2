From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Sat, 23 Jul 2022 21:09:23 +0000
Message-ID: <180887.rc928165306@nixpkgs.nixlore.dev>
In-Reply-To: <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928165306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-top/default.nix b/pkgs/applications/misc/rofi-top/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "davatorium";
> +    repo = pname;
> +    rev = "9416addf91dd1bd25dfd5a8c5f1c7297c444408e";
> +    sha256 = "sha256-lNsmx1xirepITpUD30vpcs5slAQYQcvDW8FkA2K9JtU=";
> +  };
> +

```suggestion

  patches = [
    ./0001-Patch-plugindir-to-output.patch
    ./0002-Patch-add-cairo.patch
  ];

```

can we upstream this?
