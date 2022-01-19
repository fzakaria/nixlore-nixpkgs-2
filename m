From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Wed, 19 Jan 2022 01:46:48 +0000
Message-ID: <155541.rc787286583@nixpkgs.nixlore.dev>
In-Reply-To: <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787286583
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-vouEFybcz27bcw/CpAGjFY8NYWQC+V0IE7h1a8XufZ0=";
> +  };
> +
> +  passthru.tests.colorize-hello-world = callPackage ./test-colorizes-hello-world.nix {};
> +
> +  meta = with lib; {
> +    description = "Colour your text / terminal to be more gay";
> +    longDescripton = ''

```suggestion
    longDescription = ''
```
