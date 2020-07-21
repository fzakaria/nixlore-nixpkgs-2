From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Tue, 21 Jul 2020 17:55:30 +0000
Message-ID: <89775.rc458284191@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r458284191
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
> @@ -357,8 +379,30 @@
> [...]
> +    revision = "29-default-x86_64";
> +    displayName = "Intel x86 Atom_64 System Image";
> +    archives.all = fetchurl {
> +      url = https://dl.google.com/android/repository/sys-img/android/x86_64-29_r07-windows.zip;
> +      sha1 = "c8e307b885a68f71b4889a70bffea729fc4ecbfa";
> +    };
> +  };
> +  "29".default."x86_64" = {

Here is another type of duplicate, `name` below matches `name` above
