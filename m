From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glom: unstable -> 1.32.0
Date: Fri, 14 Aug 2020 13:07:51 +0000
Message-ID: <95423.rc470612321@nixpkgs.nixlore.dev>
In-Reply-To: <95423.patch.06b94940290c@nixpkgs.nixlore.dev>
References: <95423@nixpkgs.nixlore.dev> <95423.patch.06b94940290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95423#discussion_r470612321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glom/default.nix b/pkgs/applications/misc/glom/default.nix
> @@ -93,7 +91,8 @@ in stdenv.mkDerivation rec {
>      evince
>      isocodes
>      python3.pkgs.pygobject3
> -    gtksourceviewmm4

Hmm, weird that they did not include the gtksourceview bump in the release.

But it indeed looks like it is newer than fa5ff04f, compare commits in [current master](https://gitlab.gnome.org/GNOME/glom/-/commits/08299548799c31b219833b335f816f93620bd16a) with the [release](https://gitlab.gnome.org/GNOME/glom/-/commits/1.32.0).
