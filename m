From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 16:02:31 +0000
Message-ID: <165544.rc834475759@nixpkgs.nixlore.dev>
In-Reply-To: <165544.patch.40717afe6046@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev> <165544.patch.40717afe6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544#discussion_r834475759
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lfimg/default.nix b/pkgs/tools/misc/lfimg/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, wkhtmltopdf
> +, epub-thumbnailer
> +, poppler
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lfimg";
> +  version = "87b1f6b";

Can you change these from commit sha to `unstable-0000-00-00` (fill in the commit date) and use a full sha for the rev
