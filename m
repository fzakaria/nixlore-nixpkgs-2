From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.myst-parser: 0.18.1 -> 0.19.0
Date: Wed, 01 Mar 2023 10:47:44 +0000
Message-ID: <218964.rc1121510593@nixpkgs.nixlore.dev>
In-Reply-To: <218964.patch.b87e0810c7be@nixpkgs.nixlore.dev>
References: <218964@nixpkgs.nixlore.dev> <218964.patch.b87e0810c7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218964#discussion_r1121510593
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage rec {
>      owner = "executablebooks";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-wgRZwafAF05LtwjH6SVKzsY7bKeZ6lUlM3dB5PdOn1E=";
> +    sha256 = "sha256-5l22iEteXNcgyW8Qq7MTZeHfN8CvledBPq7dZiytPkw=";
>    };
>  
>    postPatch = ''

Would you mind removing these `substituteInPlace`? since it's no longer needed
