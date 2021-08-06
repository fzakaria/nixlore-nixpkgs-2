From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: drop libgrss
Date: Fri, 06 Aug 2021 09:35:23 +0000
Message-ID: <131697.rc684097063@nixpkgs.nixlore.dev>
In-Reply-To: <131697.rc684094716@nixpkgs.nixlore.dev>
References: <131697@nixpkgs.nixlore.dev> <131697.rc684094716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131697#discussion_r684097063
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker-miners/default.nix b/pkgs/development/libraries/tracker-miners/default.nix
> @@ -108,6 +106,7 @@ stdenv.mkDerivation rec {
>    mesonFlags = [
>      # TODO: tests do not like our sandbox
>      "-Dfunctional_tests=false"
> +    "-Dminer_rss=false"

Will do, good point.
