From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 01:41:06 +0000
Message-ID: <137069.rc718995852@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc718715291@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc718715291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718995852
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/common.nix b/pkgs/development/python-modules/gast/common.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +    owner = "serge-sans-paille";
> +    repo = "gast";
> +    rev = version;
> +  };
> +
> +  checkInputs = [ astunparse ];

Done in https://github.com/NixOS/nixpkgs/pull/137069/commits/87601a2eb31f2d04a2cf9d42d3500f0df6cde91f.
