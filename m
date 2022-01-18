From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Tue, 18 Jan 2022 23:13:50 +0000
Message-ID: <155541.rc787224948@nixpkgs.nixlore.dev>
In-Reply-To: <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787224948
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ms-jpq";
> +    repo = "gay";
> +    rev = "1e3e96815c68214533a925c86a52b0acf832a359";
> +    sha256 = "sha256-vouEFybcz27bcw/CpAGjFY8NYWQC+V0IE7h1a8XufZ0=";
> +  };
> +
> +  passthru.tests.colorize-hello-world = callPackage ./test-colorizes-hello-world.nix {};

```suggestion
  passthru.tests.colorize-hello-world = callPackage ./test-colorizes-hello-world.nix {};

```
