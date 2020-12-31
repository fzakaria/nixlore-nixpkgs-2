From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: init at 2020-12-26
Date: Thu, 31 Dec 2020 13:59:32 +0000
Message-ID: <108027.rc550488928@nixpkgs.nixlore.dev>
In-Reply-To: <108027.patch.e03e3c5fad8b@nixpkgs.nixlore.dev>
References: <108027@nixpkgs.nixlore.dev> <108027.patch.e03e3c5fad8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108027#discussion_r550488928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    rev = "813b73185a18725e4f6021981d17221d6ee23a19";
> +    sha256 = "sha256-lTqXTG5ZTPmhCgt+BVzOwjKEIj+bLGUa+IxJq+XtHUg=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DKALDI_BUILD_TEST=off"
> +    "-DBUILD_SHARED_LIBS=on"
> +  ];

```suggestion
  ];

```
