From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 01:18:21 +0000
Message-ID: <119986.rc617136076@nixpkgs.nixlore.dev>
In-Reply-To: <119986.rc617131522@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.rc617131522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617136076
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -15,58 +15,77 @@
> [...]
>  , withI18n
> -, gtk3
> +, withWayland
>  }:
>  
>  assert lib.asserts.assertMsg (!(withOCE && stdenv.isAarch64)) "OCE fails a test on Aarch64";
>  assert lib.asserts.assertMsg (!(withOCC && withOCE))
>    "Only one of OCC and OCE may be enabled";

hey, that's not even my change!
