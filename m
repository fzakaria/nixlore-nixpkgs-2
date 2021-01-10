From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 11:16:07 +0000
Message-ID: <108923.rc554551784@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554539998@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554539998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554551784
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -329,15 +332,12 @@ let
> [...]
> -      broken = !(xlaSupport -> cudaSupport) || !isPy3k;
> +      broken = !(xlaSupport -> cudaSupport);
>      };
>    };
>  
>  in buildPythonPackage {
>    inherit version pname;
> -  disabled = isPy27;

Done.
