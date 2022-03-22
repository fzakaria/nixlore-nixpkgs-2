From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: switch to python3
Date: Tue, 22 Mar 2022 02:07:55 +0000
Message-ID: <165184.rc831707979@nixpkgs.nixlore.dev>
In-Reply-To: <165184.patch.3901b14926e1@nixpkgs.nixlore.dev>
References: <165184@nixpkgs.nixlore.dev> <165184.patch.3901b14926e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165184#discussion_r831707979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/munin/default.nix b/pkgs/servers/monitoring/munin/default.nix
> @@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
>      "DESTDIR=$(out)"
>      "PERLLIB=$(out)/${perlPackages.perl.libPrefix}"
>      "PERL=${perlPackages.perl.outPath}/bin/perl"
> -    "PYTHON=${python2.outPath}/bin/python"
> +    "PYTHON=${python3.outPath}/bin/python"

```suggestion
    "PYTHON=${python3.interpreter}"
```
