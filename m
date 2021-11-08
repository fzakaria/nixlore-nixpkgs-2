From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.7.0 -> 1.7.1
Date: Mon, 08 Nov 2021 18:54:29 +0000
Message-ID: <145041.rc745005734@nixpkgs.nixlore.dev>
In-Reply-To: <145041.rc744706598@nixpkgs.nixlore.dev>
References: <145041@nixpkgs.nixlore.dev> <145041.rc744706598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145041#discussion_r745005734
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -3,27 +3,20 @@
> [...]
>      repo = "dunst";
>      rev = "v${version}";
> -    sha256 = "sha256-BWbvGetXXCXbfPRY+u6gEfzBmX8PLSnI6a5vfCByiC0=";
> +    sha256 = "0v15fhwzcg7zfn092sry0f4qb6dccz9bb312y9dadg745wf3n9qw";
>    };
>  
> -  patches = [
> -    (fetchpatch {

done in https://github.com/NixOS/nixpkgs/pull/145095
