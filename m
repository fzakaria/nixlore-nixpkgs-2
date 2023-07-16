From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ProcDaemon: init at 0.23
Date: Sun, 16 Jul 2023 15:10:18 +0000
Message-ID: <243809.rc1264699807@nixpkgs.nixlore.dev>
In-Reply-To: <243809.patch.d2fe917462c0@nixpkgs.nixlore.dev>
References: <243809@nixpkgs.nixlore.dev> <243809.patch.d2fe917462c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243809#discussion_r1264699807
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -20229,6 +20229,21 @@ with self; {
> [...]
>    };
>  
> +  ProcDaemon = buildPerlPackage {
> +    pname = "Proc-Daemon";
> +    version = "0.23";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AK/AKREAL/Proc-Daemon-0.23.tar.gz";
> +      sha256 = "34c0b85b7948b431cbabc97cee580835e515ccf43badbd8339eb109474089b69";

```suggestion
      hash = "sha256-NMC4W3lItDHLq8l87lgINeUVzPQ7rb2DOesQlHQIm2k=";
```
