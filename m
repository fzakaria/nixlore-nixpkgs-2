From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Tue, 20 Jul 2021 11:54:26 +0000
Message-ID: <130663.rc673053715@nixpkgs.nixlore.dev>
In-Reply-To: <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673053715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  in
> +    ''
> +      export ${var}=$(readlink -f lib)
> +      patchShebangs ..
> +    '';
> +
> +  meta = with lib; {
> +    description = "A Satisfiability Modulo Theories (SMT) solvers for the theories of fixed-size bit-vectors, floating-point arithmetic, arrays, uninterpreted functions and their combinations";

The description is to long.
