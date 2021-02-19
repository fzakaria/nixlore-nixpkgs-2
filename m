From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blinker: execute tests
Date: Fri, 19 Feb 2021 16:12:03 +0000
Message-ID: <113693.rc579301052@nixpkgs.nixlore.dev>
In-Reply-To: <113693.rc579284609@nixpkgs.nixlore.dev>
References: <113693@nixpkgs.nixlore.dev> <113693.rc579284609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113693#discussion_r579301052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinker/default.nix b/pkgs/development/python-modules/blinker/default.nix
> @@ -9,6 +9,9 @@ buildPythonPackage rec {
>      sha256 = "1dpq0vb01p36jjwbhhd08ylvrnyvcc82yxx3mwjx6awrycjyw6j7";
>    };
>  
> +  propagatedBuildInputs = [ nose pytestCheckHook ];

Yes, would be better to place those two there :wink:
