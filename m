From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.9.12 -> 2.10.0; ansible_2_7: drop
Date: Fri, 21 Aug 2020 13:42:36 +0000
Message-ID: <95683.rc474705714@nixpkgs.nixlore.dev>
In-Reply-To: <95683.rc474689378@nixpkgs.nixlore.dev>
References: <95683@nixpkgs.nixlore.dev> <95683.rc474689378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95683#discussion_r474705714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "ansible";
>      repo = "ansible";
>      rev = "v${version}";
> -    sha256 = "0c794k0cyl54807sh9in0l942ah6g6wlz5kf3qvy5lhd581zlgyb";
> +    sha256 = "0k9rs5ajx0chaq0xr1cj4x7fr5n8kd4y856miss6k01iv2m7yx42";
>    };

Whoops, fixed.
