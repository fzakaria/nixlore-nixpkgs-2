From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Androidenv update
Date: Wed, 19 Aug 2020 17:34:46 +0000
Message-ID: <95805.rc473207519@nixpkgs.nixlore.dev>
In-Reply-To: <95805.patch.af213d104e5e@nixpkgs.nixlore.dev>
References: <95805@nixpkgs.nixlore.dev> <95805.patch.af213d104e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95805#discussion_r473207519
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
> @@ -281,6 +281,28 @@
> [...]
> +  };
> +  "29".default."x86" = {
> +    name = "system-image-29-default-x86";
> +    path = "system-images/android-29/default/x86";
> +    revision = "29-default-x86";
> +    displayName = "Intel x86 Atom System Image";
> +    archives.all = fetchurl {
> +      url = "https://dl.google.com/android/repository/sys-img/android/x86-29_r07-darwin.zip";

dupe url, and sha1 too
