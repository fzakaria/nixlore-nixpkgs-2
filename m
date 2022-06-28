From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Tue, 28 Jun 2022 06:19:32 +0000
Message-ID: <179335.rc908076290@nixpkgs.nixlore.dev>
In-Reply-To: <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r908076290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/common.nix b/pkgs/tools/security/semgrep/common.nix
> @@ -0,0 +1,55 @@
> [...]
> +      enforcing code standards at editor, commit, and CI time. Semgrep analyzes
> +      code locally on your computer or in your build environment: code is never
> +      uploaded. Its rules look like the code you already write; no abstract
> +      syntax trees, regex wrestling, or painful DSLs.
> +    '';
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ jk ];
> +    # limited by semgrep-core

Shouldn't the `sourceProvenance` marking go here, since `common.nix` is a fully-formed `callPackage` target?
