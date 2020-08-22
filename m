From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 22 Aug 2020 21:32:25 +0000
Message-ID: <89775.rc475140298@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc458288676@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc458288676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r475140298
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
> @@ -47,18 +47,116 @@
> [...]
> +    archives.all = fetchurl {
> +      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-darwin.zip;
> +      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
> +      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-linux.zip;
> +      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
> +    };
> +  };
> +  "R".google_apis_playstore."x86" = {

Fixed in latest push.
