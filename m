From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Tue, 21 Jul 2020 17:56:42 +0000
Message-ID: <89775.rc458284938@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r458284938
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
> @@ -47,18 +47,116 @@
> [...]
> +    displayName = "Google Play Intel x86 Atom_64 System Image";
> +    archives.all = fetchurl {
> +      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-windows.zip;
> +      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
> +    };
> +  };
> +  "29".google_apis_playstore."x86_64" = {
> +    name = "system-image-29-google_apis_playstore-x86_64";

Duplicate of above
