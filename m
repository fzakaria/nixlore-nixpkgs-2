From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perlPackages.AppMusicChordPro: init at 0.977
Date: Wed, 14 Oct 2020 09:22:28 +0000
Message-ID: <100295.rc504530881@nixpkgs.nixlore.dev>
In-Reply-To: <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev> <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295#discussion_r504530881
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -597,6 +597,35 @@ let
>      };
>    };
>  
> +  AppMusicChordPro = buildPerlPackage {
> +    pname = "App-Music-ChordPro";
> +    version = "0.977";
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/J/JV/JV/App-Music-ChordPro-0.977.tar.gz;

```suggestion
      url = "mirror://cpan/authors/id/J/JV/JV/App-Music-ChordPro-0.977.tar.gz";
```
