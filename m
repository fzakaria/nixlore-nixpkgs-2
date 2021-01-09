From: "hirenashah" <hirenashah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Sat, 09 Jan 2021 18:03:04 +0000
Message-ID: <108859.rc554454786@nixpkgs.nixlore.dev>
In-Reply-To: <108859.rc554445493@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.rc554445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r554454786
X-GitHub-Login: hirenashah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "1rk71ls33a38wx8i22plsi7d89cqqxrfxknq5i4f9igsw1ipm4gn";
> +  };
> +
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk368_08_11_2017_build_121";
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url = "http://www.steinberg.net/en/company/developers.html";

Yes, I took it from airwave package. Steinberg is not hosting the zip anymore. I updated the url to be a copy of it that I found in the Internet Archive.
