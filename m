From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chaos-lang: init at 0.2.0
Date: Thu, 05 Aug 2021 14:45:43 +0000
Message-ID: <132525.rc683523730@nixpkgs.nixlore.dev>
In-Reply-To: <132525.patch.7880653af648@nixpkgs.nixlore.dev>
References: <132525@nixpkgs.nixlore.dev> <132525.patch.7880653af648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132525#discussion_r683523730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chaos/default.nix b/pkgs/development/compilers/chaos/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  doInstallCheck = true;
> +
> +  preInstallCheck = ''
> +    sed -i tests/compiler.sh \
> +        -e "/cout=/s,chaos,$out/bin/chaos,"
> +  '';
> +
> +  installCheckTarget = "test-compiler";

Missing meta.
