From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Wed, 06 Jul 2022 08:47:39 +0000
Message-ID: <179335.rc914583083@nixpkgs.nixlore.dev>
In-Reply-To: <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r914583083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rm -r ./src/semgrep/{lang,semgrep_interfaces}
> +    # link submodule dependencies
> +    ln -s ${common.langsSrc}/ ./src/semgrep/lang
> +    ln -s ${common.interfacesSrc}/ ./src/semgrep/semgrep_interfaces
> +  '';
> +
> +  # tests have some 'addopts' thing pytest doesn't like
> +  doCheck = false;

Are we missing a pytest plugin?
