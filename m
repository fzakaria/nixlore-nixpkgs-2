From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CommandRunner: init at 0.103
Date: Thu, 26 Nov 2020 10:57:20 +0000
Message-ID: <104974.rc530944939@nixpkgs.nixlore.dev>
In-Reply-To: <104974.patch.c8251d458e69@nixpkgs.nixlore.dev>
References: <104974@nixpkgs.nixlore.dev> <104974.patch.c8251d458e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104974#discussion_r530944939
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3134,6 +3134,23 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SK/SKAJI/Command-Runner-0.103.tar.gz";
> +      sha256 = "0f180b5c3b3fc9db7b83d4a5fdd959db34f7d6d2472f817dbf8b4b795a9dc82a";
> +    };
> +    buildInputs = [ ModuleBuildTiny ];
> +    propagatedBuildInputs = [ CaptureTiny StringShellQuote Win32ShellQuote ];
> +    meta = {
> +      homepage = https://github.com/skaji/Command-Runner;

```suggestion
      homepage = "https://github.com/skaji/Command-Runner";
```
