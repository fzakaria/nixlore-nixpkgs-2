From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mir_eval: init at 0.7, add carlthome as maintainer
Date: Sun, 14 May 2023 19:37:41 +0000
Message-ID: <231901.rc1193198592@nixpkgs.nixlore.dev>
In-Reply-To: <231901.patch.d4e59e7f4a05@nixpkgs.nixlore.dev>
References: <231901@nixpkgs.nixlore.dev> <231901.patch.d4e59e7f4a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231901#discussion_r1193198592
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mir_eval/default.nix b/pkgs/development/python-modules/mir_eval/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, fetchPypi
> +, future
> +, six
> +, numpy
> +, scipy
> +, matplotlib
> +}:
> +buildPythonPackage rec {

I would add newline inbetween here because it seems like that's the common thing in nixpkgs
```suggestion
}:

buildPythonPackage rec {
```
