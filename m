From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-genkfs: init at 1.3.2
Date: Fri, 16 Oct 2020 18:39:59 +0000
Message-ID: <99283.rc506658090@nixpkgs.nixlore.dev>
In-Reply-To: <99283.patch.04b7c0aff7c2@nixpkgs.nixlore.dev>
References: <99283@nixpkgs.nixlore.dev> <99283.patch.04b7c0aff7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99283#discussion_r506658090
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/genkfs/default.nix b/pkgs/development/tools/knightos/genkfs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ asciidoc libxslt.bin ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://knightos.org/";
> +    description = "Writes a KFS filesystem into a ROM file";

```suggestion
    description = "Utility to write a KFS filesystem into a ROM file";
```
