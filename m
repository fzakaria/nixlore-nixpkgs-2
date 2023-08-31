From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 31 Aug 2023 20:53:56 +0000
Message-ID: <250753.rc1312218025@nixpkgs.nixlore.dev>
In-Reply-To: <250753.rc1304617284@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.rc1304617284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1312218025
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> +    sha256 = "sha256-I25ylQp6kHZx6Q7Ph5r3abWlQ6yeIHIDdS1eGCyArZ0=";
> +  };
> +  clfft = fetchFromGitHub {
> +    owner = pname;
> +    repo = "clfft";
> +    rev = "760096b37dcc4f18ccd1aac53f3501a83b83449c";
> +    sha256 = "sha256-vJo1YfC2AJIbbRj/zTfcOUmi0Oj9v64NfA9MfK8ecoY=";
> +  };

Seconded
