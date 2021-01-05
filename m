From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastp: init 0.20.1
Date: Tue, 05 Jan 2021 01:11:14 +0000
Message-ID: <108432.rc551660476@nixpkgs.nixlore.dev>
In-Reply-To: <108432.patch.bdf3d727ca04@nixpkgs.nixlore.dev>
References: <108432@nixpkgs.nixlore.dev> <108432.patch.bdf3d727ca04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108432#discussion_r551660476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/fastp/default.nix b/pkgs/applications/science/biology/fastp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ zlib ];
> +
> +  installPhase = ''
> +    install -D fastp $out/bin/fastp
> +  '';
> +
> +  meta = with stdlib.lib; {

```suggestion
  meta = with stdenv.lib; {
```
