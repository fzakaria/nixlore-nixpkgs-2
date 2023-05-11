From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Thu, 11 May 2023 11:54:01 +0000
Message-ID: <231178.rc1191056145@nixpkgs.nixlore.dev>
In-Reply-To: <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev> <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#discussion_r1191056145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wapp/default.nix b/pkgs/development/libraries/wapp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    cat <<EOF > $out/lib/wapp/pkgIndex.tcl
> +    package ifneeded wapp 1.0 [list source [file join \$dir wapp.tcl]]
> +    EOF
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://wapp.tcl-lang.org/home/doc/trunk/README.md";
> +    description = "Wapp is a framework for writing web applications in Tcl";

```suggestion
    description = "A framework for writing web applications in Tcl";
```
> For brevity, don’t repeat the name of package — just describe what it does.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
