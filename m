From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.7.0 -> 1.7.1
Date: Mon, 08 Nov 2021 13:07:43 +0000
Message-ID: <145041.rc744706598@nixpkgs.nixlore.dev>
In-Reply-To: <145041.patch.8adc5dddd817@nixpkgs.nixlore.dev>
References: <145041@nixpkgs.nixlore.dev> <145041.patch.8adc5dddd817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145041#discussion_r744706598
X-GitHub-Login: SuperSandro2000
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

Please remove the unused fetchpatch from inputs.
