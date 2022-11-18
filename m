From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Fri, 18 Nov 2022 20:55:51 +0000
Message-ID: <201803.rc1026871138@nixpkgs.nixlore.dev>
In-Reply-To: <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1026871138
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-7SA8Eu8P/b47pDiOyV25gxx25E5nP0yw96CRpb2Y1BY=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    awacs
> +    cfn-flip
> +    typing-extensions

only required for Python < 3.8: https://github.com/cloudtools/troposphere/blob/4.1.0/setup.cfg#L34
