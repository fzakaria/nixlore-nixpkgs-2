From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:39:06 +0000
Message-ID: <178901.rc939457847@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.a2b1e3cc6bfd@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.a2b1e3cc6bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939457847
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # sigabrt
> +  # checkInputs = [pytest];
> +  # checkPhase = ''
> +  #   pytest
> +  # '';
> +
> +  doCheck = false;

Please try using [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook), or comment why the tests are skipped. If you still chose skip it, please remove the commented checkPhase code.
