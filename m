From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 13 Apr 2022 10:22:08 +0000
Message-ID: <165484.rc849324024@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc849320085@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc849320085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r849324024
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "brouberol";
> +    repo = "contexttimer";
> +    rev = "v${version}";
> +    sha256 = "sha256-pGgJNp+N41c7onDOv9t+iV5JJsXDIFtGMkbyoAyASQE=";
> +  };
> +
> +  patches = [ ./fix.patch ];

oh that is nicer indeed.
