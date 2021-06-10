From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 14:43:30 +0000
Message-ID: <126483.rc649251932@nixpkgs.nixlore.dev>
In-Reply-To: <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649251932
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    make install BINDIR=$out
> +    runHook postInstallPhase
> +  '';
> +
> +  # passthru.tests = { inherit dose3; }; # To-Do: To be enabled when Dose3 PR is accepted.
> +
> +  meta = with lib; {
> +    description = "CUDF (for Common Upgradeability Description Format) is a format for describing upgrade scenarios in package-based Free and Open Source Software distribution.";

Please check https://nixos.org/manual/nixpkgs/stable/#var-meta-description
