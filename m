From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 20:59:29 +0000
Message-ID: <149487.rc767193251@nixpkgs.nixlore.dev>
In-Reply-To: <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev> <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#discussion_r767193251
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
> @@ -23,8 +23,8 @@ let
>      src = fetchFromGitHub {
>        owner = "lv2-porting-project";
>        repo = "JUCE";
> -      rev = "f7eb3b4681c1fb4735bcd388d7a5ed10ccd24aba";
> -      sha256 = "sha256-jwWDB0XXaKkHJDNOSnhV4tDd+2lt61Qp8gFwXDuY63c=";
> +      rev = "5106d9d77b892c22afcb9379c13982f270429e2e";

Since this is technically a derivation as well, please update the date in the version above this as well.
