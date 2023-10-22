From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Sun, 22 Oct 2023 10:29:38 +0000
Message-ID: <240329.rc1367879116@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.6be18c387c86@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.6be18c387c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1367879116
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anitopy/default.nix b/pkgs/development/python-modules/anitopy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "igorcmoura";
> +    repo = "anitopy";
> +    rev = "v${version}";
> +    hash = "sha256-xXEf7AJKg7grDmkKfFuC4Fk6QYFJtezClyfA3vq8TfQ=";
> +  };
> +
> +  format = "setuptools";

same as with the other two please move it up to version
