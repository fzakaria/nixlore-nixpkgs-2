From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Androidenv update
Date: Wed, 19 Aug 2020 17:34:33 +0000
Message-ID: <95805.rc473207389@nixpkgs.nixlore.dev>
In-Reply-To: <95805.patch.af213d104e5e@nixpkgs.nixlore.dev>
References: <95805@nixpkgs.nixlore.dev> <95805.patch.af213d104e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95805#discussion_r473207389
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
> @@ -281,6 +281,28 @@
> [...]
> +    revision = "29-default-x86";
> +    displayName = "Intel x86 Atom System Image";
> +    archives.all = fetchurl {
> +      url = "https://dl.google.com/android/repository/sys-img/android/x86-29_r07-windows.zip";
> +      sha1 = "e0e6504734f601c28350528d39a4b17b3e0f82dc";
> +    };
> +  };
> +  "29".default."x86" = {

This is the same attr as the one above. It looks like https://github.com/NixOS/nixpkgs/issues/95512 is still a problem. I guess we need to tweak generate.sh /cc @svanderburg
