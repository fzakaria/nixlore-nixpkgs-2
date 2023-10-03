From: "AurelienRichez" <AurelienRichez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Tue, 03 Oct 2023 11:56:49 +0000
Message-ID: <258507.rc1343981820@nixpkgs.nixlore.dev>
In-Reply-To: <258507.patch.b4bdd0c4f203@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev> <258507.patch.b4bdd0c4f203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#discussion_r1343981820
X-GitHub-Login: AurelienRichez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/21.nix b/pkgs/development/compilers/openjdk/openjfx/21.nix
> @@ -0,0 +1,113 @@
> [...]
> +, withMedia ? true
> +, withWebKit ? false
> +}:
> +
> +let
> +  major = "21";
> +  update = "";
> +  build = "+35";

Looks like the actual tag is `-ga` (which is identical to the version +31 and +30): https://github.com/openjdk/jfx/tags

with that I get as hash `sha256-deNAGfnA6gwcAa64l0AWdkX+vJd3ZOfIgAifSl+/m+s=`
