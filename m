From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 02:56:00 +0000
Message-ID: <93568.rc457806132@nixpkgs.nixlore.dev>
In-Reply-To: <93568.rc457801790@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.rc457801790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r457806132
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenvNoCC, buildPackages, fetchurl }:
> +
> +stdenvNoCC.mkDerivation {
> +  name = "binary-relibc-latest";
> +
> +  # snapshot of https://static.redox-os.org/toolchain/x86_64-unknown-redox/relibc-install.tar.gz
> +  src = fetchTarball {

noticed the hash was different also (when using fetchurl at least)
```
  wanted: sha256:0p1bxffbbl1bp8glwg2iqb18zjx678kyn91afjr5czlmcrrp3ybw
  got:    sha256:1hjdzrj67jdag3pm8h2dqh6xipbfxr6f4navdra6q1h83gl7jkd9

```
