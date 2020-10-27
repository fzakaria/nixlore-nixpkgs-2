From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Tue, 27 Oct 2020 19:48:19 +0000
Message-ID: <101868.rc512984435@nixpkgs.nixlore.dev>
In-Reply-To: <101868@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#discussion_r512984435
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/bin.nix b/pkgs/development/compilers/fasmg/bin.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    install -D fasmg${stdenvNoCC.lib.optionalString
> +                      stdenvNoCC.isx86_64 ".x64"} $out/bin/fasmg
> +  '';
> +
> +  meta = with stdenvNoCC.lib; {
> +    description = "x86(-64) macro assembler to binary, MZ, PE, COFF, and ELF";
> +    homepage = "https://flatassembler.net/download.php";

```suggestion
    homepage = "https://flatassembler.net/";
```
