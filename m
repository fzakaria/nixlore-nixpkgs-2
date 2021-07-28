From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 08:01:32 +0000
Message-ID: <131741.rc678068375@nixpkgs.nixlore.dev>
In-Reply-To: <131741.rc677972678@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.rc677972678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r678068375
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      # The reproduction of build_remoting.py
> +      cmake -S remoting -B remoting/linux64 -D RPCLIB=${rpclib}
> +      cmake --build remoting/linux64 --config Release
> +    '';
> +
> +  # Some of tests are supposed to be failing in upstream, so we don't use
> +  # them for package verification at the moment.
> +  doCheck = false;

Done! That's a good suggestion. Once the tests will be ready, I will fix that.
