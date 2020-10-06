From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multilockscreen: init at 1.0.0
Date: Tue, 06 Oct 2020 03:37:12 +0000
Message-ID: <99688.rc499987763@nixpkgs.nixlore.dev>
In-Reply-To: <99688.patch.0f69d69dc4ea@nixpkgs.nixlore.dev>
References: <99688@nixpkgs.nixlore.dev> <99688.patch.0f69d69dc4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99688#discussion_r499987763
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/multilockscreen/default.nix b/pkgs/misc/screensavers/multilockscreen/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "multilockscreen";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jeffmhubbard";
> +    repo = pname;
> +    rev = "v1.0.0";

```suggestion
    rev = "v${version}";
```
