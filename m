From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zopfli: 0.1.7 -> 0.1.8
Date: Sat, 03 Apr 2021 20:45:46 +0000
Message-ID: <118398.rc606708720@nixpkgs.nixlore.dev>
In-Reply-To: <118398.rc606677373@nixpkgs.nixlore.dev>
References: <118398@nixpkgs.nixlore.dev> <118398.rc606677373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118398#discussion_r606708720
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zopfli/default.nix b/pkgs/development/python-modules/zopfli/default.nix
> @@ -2,14 +2,15 @@
> [...]
>      inherit pname version;
> -    sha256 = "512892714f0e3dcc9a77222cb509ed519f41ce2b92467e47a4b406a23b48561a";
> +    sha256 = "8b977dc07e3797907ab59e08096583bcd0b7e6c739849fbbeec09263f6356623";
>      extension = "zip";
>    };
>  
> +  # doesn't work with pytestCheckHook
>    checkInputs = [ pytest ];

Whatever `buildPythonPackage` does by default. Point is what I had worked, I just wanted to check if there was potential for a refactor, but turns out: nope which this comment informs ppl about who may try the same thing.
