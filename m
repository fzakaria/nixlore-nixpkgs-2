From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.13.1 -> 2.14
Date: Thu, 12 Jan 2023 16:02:46 +0000
Message-ID: <208291.rc1068309044@nixpkgs.nixlore.dev>
In-Reply-To: <208291.rc1067563199@nixpkgs.nixlore.dev>
References: <208291@nixpkgs.nixlore.dev> <208291.rc1067563199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208291#discussion_r1068309044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcms2/default.nix b/pkgs/development/libraries/lcms2/default.nix
> @@ -1,24 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mm2";
> +    repo = "Little-CMS";
> +    rev = "lcms${version}";
> +    sha256 = "sha256-E4D25wRUPNvcaCR9Hx72Hfsb3sc7P5yb8EgfExFxZFg=";
> +  };
> +
>    propagatedBuildInputs = [ libtiff libjpeg zlib ];

Sorry, I am not that fluent in autoconf. I was referring to the propagation part.

I don't think the pc file requires those explicitly https://github.com/mm2/Little-CMS/blob/master/lcms2.pc.in
