From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Tue, 27 Apr 2021 09:45:43 +0000
Message-ID: <119038.rc621048217@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r621048217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix b/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix
> @@ -0,0 +1,103 @@
> [...]
> +  '';
> +
> +in
> +pkgs.stdenv.mkDerivation {
> +  name = "${pname}-deps-${version}.nix";
> +
> +  phases = [ "installPhase" ];
> +

```suggestion
```
Please do not overwrite the phases and disable the ones which are not required.
