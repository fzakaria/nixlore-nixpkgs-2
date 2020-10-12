From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perlPackages.AppMusicChordPro: init at 0.977
Date: Mon, 12 Oct 2020 13:29:53 +0000
Message-ID: <100295.rc503296841@nixpkgs.nixlore.dev>
In-Reply-To: <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev> <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295#discussion_r503296841
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2487,6 +2500,21 @@ let
>      };
>    };
>  
> +  ChordPro = buildPerlPackage {
> +    pname = "App-Music-ChordPro";
> +    version = "0.974";

```suggestion
    version = "0.977";
```

0.977 is latest on CPAN
