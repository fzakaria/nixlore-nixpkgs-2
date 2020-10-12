From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perlPackages.AppMusicChordPro: init at 0.977
Date: Mon, 12 Oct 2020 14:00:00 +0000
Message-ID: <100295.rc503316279@nixpkgs.nixlore.dev>
In-Reply-To: <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev> <100295.patch.f37f5381b106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295#discussion_r503316279
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2487,6 +2500,21 @@ let
> [...]
> +    version = "0.974";
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/J/JV/JV/App-Music-ChordPro-0.974.tar.gz;
> +      sha256 = "7fae50535dcb7f68171a8c1f8ad49b13563f406fb1d44eba78b349e7ef83a8af";
> +    };
> +    propagatedBuildInputs = [ AppPackager FileLoadLines FontTTF IOString ImageInfo PDFAPI2 StringInterpolateNamed ];
> +    meta = {
> +      homepage = http://www.chordpro.org;

```suggestion
      homepage = "http://www.chordpro.org";
```

Quote URLs per https://github.com/NixOS/rfcs/pull/45
