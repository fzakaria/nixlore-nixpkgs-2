From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tpm2-tss: 2.3.2 -> 2.4.1
Date: Tue, 16 Jun 2020 11:54:19 +0000
Message-ID: <90595.rc440792146@nixpkgs.nixlore.dev>
In-Reply-To: <90595.patch.26e44ab10a3b@nixpkgs.nixlore.dev>
References: <90595@nixpkgs.nixlore.dev> <90595.patch.26e44ab10a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90595#discussion_r440792146
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -1,35 +1,28 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "tpm2-tss";
> -  version = "2.3.2";
> +  version = "2.4.1";
>  
>    src = fetchurl {

It would also be nice here to use `fetchFromGitHub` to avoid manually building such a complex URL by hand.
