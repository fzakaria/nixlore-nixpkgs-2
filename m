From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 22:09:31 +0000
Message-ID: <131741.rc678686270@nixpkgs.nixlore.dev>
In-Reply-To: <131741.rc678224018@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.rc678224018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r678686270
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +  cvode = stdenv.mkDerivation {
> +    pname = "cvode";
> +    version = "5.3.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "LLNL";
> +      repo = "sundials";
> +      rev = "v5.3.0";

Done.
