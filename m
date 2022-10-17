From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mec: init at 0.1.0
Date: Mon, 17 Oct 2022 07:33:49 +0000
Message-ID: <196365.rc996702948@nixpkgs.nixlore.dev>
In-Reply-To: <196365.patch.bcf1bed225e3@nixpkgs.nixlore.dev>
References: <196365@nixpkgs.nixlore.dev> <196365.patch.bcf1bed225e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196365#discussion_r996702948
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mec/default.nix b/pkgs/development/ocaml-modules/mec/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    eqaf
> +    bigarray-compat
> +    hex
> +    ff-sig
> +    ff
> +    alcotest

This looks wrong but is actually correct
