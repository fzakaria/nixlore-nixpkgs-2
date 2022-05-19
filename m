From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build error for aarch64+Musl
Date: Thu, 19 May 2022 15:54:11 +0000
Message-ID: <173595.rc877241140@nixpkgs.nixlore.dev>
In-Reply-To: <173595.patch.2d76039014aa@nixpkgs.nixlore.dev>
References: <173595@nixpkgs.nixlore.dev> <173595.patch.2d76039014aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173595#discussion_r877241140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>        url = "https://bugsfiles.kde.org/attachment.cgi?id=143535";
>        sha256 = "036zyk30rixjvpylw3c7n171n4gpn6zcp7h6ya2dz4h5r478l9i6";
>      })
> +    (fetchpatch {

Might be good to have a comment with a link to the upstream bug report, so it's easy to see how progress upstream is going?
