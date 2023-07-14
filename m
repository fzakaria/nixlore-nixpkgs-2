From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:19:34 +0000
Message-ID: <243459.rc1264019499@nixpkgs.nixlore.dev>
In-Reply-To: <243459.r1530764109@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.r1530764109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264019499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-hayfdcYAgIopfUiAR/AUWMuTzwpXvXuq6iPp9uhWN1M=";
> +  };
> +
> +  pythonRelaxDeps = true;
> +
> +  nativeBuildInputs = with py.pkgs; [
> +    pythonRelaxDepsHook

Shouldn't be necessary if you also have `postPatch` Just keep one of the two.
