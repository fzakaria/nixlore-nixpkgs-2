From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka-comfy: cleanup, 0.2.1 -> 0.3.1
Date: Sat, 16 Jul 2022 09:37:39 +0000
Message-ID: <181633.rc922658265@nixpkgs.nixlore.dev>
In-Reply-To: <181633.rc922500890@nixpkgs.nixlore.dev>
References: <181633@nixpkgs.nixlore.dev> <181633.rc922500890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181633#discussion_r922658265
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -1,14 +1,18 @@
> [...]
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "protesilaos";
> +    repo = "iosevka-comfy";
> +    rev = version;
> +    sha256 = "sha256-Ki3/8REmVb1XtvchdLZJ9Zc+EoP3LP9tvruuP/K1Xpo=";
> +  };
> +  privateBuildPlan = /. + ((builtins.unsafeDiscardStringContext src.outPath)

What does IFD mean?
