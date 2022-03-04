From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: init at 22.02
Date: Fri, 04 Mar 2022 19:07:25 +0000
Message-ID: <160488.rc819834919@nixpkgs.nixlore.dev>
In-Reply-To: <160488.rc819676802@nixpkgs.nixlore.dev>
References: <160488@nixpkgs.nixlore.dev> <160488.rc819676802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160488#discussion_r819834919
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, speexdsp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "cardinal-${version}";
> +  version = "22.02";
> +
> +  src = fetchurl {

When I use this:
```nix
  src = fetchFromGitHub {
    owner = "DISTRHO";
    repo = "Cardinal";
    rev = version;
    sha256 = "sha256-mg+BzXIciPs+6pDdjBAHsoP3w4cyK/+KA2MyTwgTVX8=";
  };
```
I get the wrong file.
