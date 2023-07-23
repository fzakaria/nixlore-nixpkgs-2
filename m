From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310.pkgs.ucsmsdk: init at 0.9.14
Date: Sun, 23 Jul 2023 22:28:39 +0000
Message-ID: <237570.rc1271568722@nixpkgs.nixlore.dev>
In-Reply-To: <237570.rc1271561039@nixpkgs.nixlore.dev>
References: <237570@nixpkgs.nixlore.dev> <237570.rc1271561039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237570#discussion_r1271568722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ucsmsdk/default.nix b/pkgs/development/python-modules/ucsmsdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "ucsmsdk";
> +    rev = "v${version}";
> +    sha256 = "sha256-lSkURvKRgW+qV1A8OT4WYsMGlxxIqaFnxQ3Rnlixdw0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyparsing
> +    setuptools

It isn't even reading that file and it just works without it.
