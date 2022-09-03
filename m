From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihp-new: init at 0.20.0
Date: Sat, 03 Sep 2022 18:29:51 +0000
Message-ID: <189561.rc962189244@nixpkgs.nixlore.dev>
In-Reply-To: <189561.rc962150261@nixpkgs.nixlore.dev>
References: <189561@nixpkgs.nixlore.dev> <189561.rc962150261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189561#discussion_r962189244
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ihp-new/default.nix b/pkgs/development/web/ihp-new/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin;
> +    cp bin/ihp-new $out;
> +    makeWrapper $out/ihp-new $out/bin/ihp-new --prefix PATH ":" "${git}/bin";
> +  '';
> +
> +  meta = with lib; {
> +    description = "Project generator for the IHP web framework";

good point. Will update this 👍
